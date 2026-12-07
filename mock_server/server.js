"use strict";

const crypto = require("crypto");
const express = require("express");
const multer = require("multer");
const QRCode = require("qrcode");

// ---------- Configuración ----------
const PORT = Number(process.env.PORT || 8000);
const SECRET = process.env.MOCK_SECRET || "mock-secret-solo-desarrollo";
const GEOFENCE = {
  enabled: process.env.GEOFENCE_ENABLED === "true",
  lat: Number(process.env.GEOFENCE_LAT || -12.0653),
  lng: Number(process.env.GEOFENCE_LNG || -75.2049),
  radius: Number(process.env.GEOFENCE_RADIUS || 300),
};
const QR_TTL_SECONDS = 20;
const QR_GRACE_SECONDS = 5;
const ON_TIME_MINUTES = 10;
const LATE_MINUTES = 30;
const MODULES = [
  "Mecánica Automotriz",
  "Computación e Informática",
  "Administración de Empresas",
  "Diseño Gráfico",
];
const FAKE_STUDENTS = [
  "ANA LUCÍA TORRES",
  "LUIS ALBERTO MENDOZA",
  "ROSA MARÍA CAMPOS",
  "JORGE LUIS PAREDES",
  "LUCÍA FERNANDA ROJAS",
  "DIEGO ARMANDO SOTO",
  "CARMEN ROSA VEGA",
  "MIGUEL ÁNGEL RÍOS",
  "PAOLA ANDREA LUNA",
  "RAÚL ENRIQUE CASTRO",
].map((full_name, i) => ({ id: `f${i + 1}`, dni: `4000000${i}`, full_name }));

const config = {
  latencyMs: Number(process.env.MOCK_LATENCY_MS || 300),
  tokenTtlSeconds: Number(process.env.TOKEN_TTL_SECONDS || 900),
};

// ---------- Estado en memoria ----------
function seedHistory(userId) {
  let seed = 42;
  const rnd = () =>
    (seed = (seed * 1664525 + 1013904223) % 4294967296) / 4294967296;
  const items = [];

  for (let d = 1; d <= 45; d++) {
    const date = new Date();
    date.setDate(date.getDate() - d);
    if ([0, 6].includes(date.getDay())) continue;

    const r = rnd();
    const status = r < 0.7 ? "ON_TIME" : r < 0.85 ? "LATE" : "ABSENT";
    const iso = date.toISOString().slice(0, 10);

    items.push({
      id: `h-${d}`,
      user_id: userId,
      session_id: `past-${d}`,
      client_id: `seed-${d}`,
      module_name: MODULES[d % MODULES.length],
      status,
      session_date: iso,
      marked_at: status === "ABSENT" ? null : `${iso}T14:05:00.000Z`,
      sync_status: "ONLINE",
      justification_status: null,
    });
  }
  return items;
}

function createState() {
  const now = Date.now();
  const session = (id, module_name, classroom, startMin, durMin, status) => ({
    id,
    module_name,
    classroom,
    starts_at: new Date(now + startMin * 60000).toISOString(),
    ends_at: new Date(now + (startMin + durMin) * 60000).toISOString(),
    status,
  });
  const attendance = seedHistory("1");
  const reasons = [
    "Cita médica programada con especialista.",
    "Problemas de transporte por bloqueo de la carretera central.",
    "Enfermedad respiratoria con indicación de reposo.",
    "Emergencia familiar que requirió mi presencia.",
  ];
  const justifications = attendance
    .filter((a) => a.status !== "ON_TIME")
    .slice(0, 6)
    .map((a, i) => {
      const status = i < 4 ? "PENDING" : i === 4 ? "APPROVED" : "REJECTED";
      a.justification_status = status;
      return {
        id: `j-seed-${i + 1}`,
        attendance_id: a.id,
        user_id: "1",
        reason: reasons[i % reasons.length],
        created_at: new Date(Date.now() - (i + 1) * 3600000).toISOString(),
        status,
        review_comment:
          status === "REJECTED"
            ? "El certificado presentado no corresponde a la fecha de la inasistencia."
            : status === "APPROVED"
              ? "Documento verificado."
              : null,
        reviewed_at: status === "PENDING" ? null : new Date().toISOString(),
        attachment: i % 2 === 0 ? "DEMO" : null,
      };
    });

  return {
    users: [
      {
        id: "1",
        dni: "12345678",
        password: "123456",
        full_name: "JOSÉ MANUEL PALOMINO BARBA",
        role: "student",
        email: "jose@epae.edu.pe",
        phone: "+51 987 654 321",
        birth_date: "2000-04-12",
        address: "Jr. Los Ángeles 123, Huancayo",
        device_uid: null,
      },
      {
        id: "2",
        dni: "87654321",
        password: "123456",
        full_name: "MARÍA ELENA QUISPE ROJAS",
        role: "teacher",
        email: "maria@epae.edu.pe",
        phone: "+51 964 123 456",
        birth_date: "1985-09-03",
        address: "Av. Ferrocarril 456, Huancayo",
        device_uid: null,
      },
      {
        id: "3",
        dni: "11111111",
        password: "123456",
        full_name: "CARLOS TORRES LEÓN",
        role: "student",
        email: "carlos@epae.edu.pe",
        phone: "+51 955 222 333",
        birth_date: "1999-01-20",
        address: "Calle Real 789, El Tambo",
        device_uid: "otro-dispositivo-registrado",
      },
    ],
    sessions: [
      session("s1", MODULES[0], "Taller 1", -5, 120, "SCHEDULED"),
      session("s2", MODULES[1], "Lab. 2", 150, 120, "SCHEDULED"),
      session("s3", MODULES[2], "Aula 4", -300, 120, "CLOSED"),
    ],
    tokens: new Map(),
    refresh: new Map(),
    manualCodes: new Map(),
    attendance,
    justifications,
    counter: 0,
  };
}

let db = createState();

// ---------- Utilidades ----------
const ok = (res, data, status = 200) => res.status(status).json({ data });
const fail = (res, status, message, code) =>
  res.status(status).json({ message, ...(code ? { code } : {}) });
const publicUser = ({ id, dni, full_name, role, email }) => ({
  id,
  dni,
  full_name,
  role,
  email,
});
const sign = (payload) =>
  crypto.createHmac("sha256", SECRET).update(payload).digest("base64url");
const nextId = (prefix) => `${prefix}-${++db.counter}`;

function distanceMeters(lat1, lng1, lat2, lng2) {
  const R = 6371000;
  const rad = (d) => (d * Math.PI) / 180;
  const dLat = rad(lat2 - lat1);
  const dLng = rad(lng2 - lng1);
  const a =
    Math.sin(dLat / 2) ** 2 +
    Math.cos(rad(lat1)) * Math.cos(rad(lat2)) * Math.sin(dLng / 2) ** 2;
  return 2 * R * Math.asin(Math.sqrt(a));
}

function issueTokens(user) {
  const access = `at_${crypto.randomBytes(24).toString("hex")}`;
  const refresh = `rt_${crypto.randomBytes(24).toString("hex")}`;
  db.tokens.set(access, {
    userId: user.id,
    exp: Date.now() + config.tokenTtlSeconds * 1000,
  });
  db.refresh.set(refresh, user.id);
  return { access_token: access, refresh_token: refresh };
}

// ---------- QR dinámico ----------
const INVALID_QR = {
  http: 422,
  code: "QR_INVALID",
  message: "El código no es válido.",
};

function issueQr(sessionId) {
  const now = Date.now();
  for (const [code, v] of db.manualCodes) {
    if (v.exp + QR_GRACE_SECONDS * 1000 < now) db.manualCodes.delete(code);
  }

  const exp = now + QR_TTL_SECONDS * 1000;
  const payload = Buffer.from(
    JSON.stringify({
      sid: sessionId,
      exp,
      n: crypto.randomBytes(4).toString("hex"),
    }),
  ).toString("base64url");
  const manual = String(crypto.randomInt(0, 1000000)).padStart(6, "0");
  db.manualCodes.set(manual, { sid: sessionId, exp });

  return {
    token: `${payload}.${sign(payload)}`,
    manual_code: manual,
    ttl_seconds: QR_TTL_SECONDS,
  };
}

function resolveCredential(raw, refMs) {
  const value = String(raw || "").trim();
  let sid;
  let exp;

  if (value.includes(".")) {
    const [payload, signature] = value.split(".");
    const a = Buffer.from(signature || "");
    const b = Buffer.from(sign(payload));
    if (a.length !== b.length || !crypto.timingSafeEqual(a, b))
      return { error: INVALID_QR };
    try {
      ({ sid, exp } = JSON.parse(Buffer.from(payload, "base64url").toString()));
    } catch {
      return { error: INVALID_QR };
    }
  } else {
    const entry = db.manualCodes.get(value);
    if (!entry) return { error: INVALID_QR };
    ({ sid, exp } = entry);
  }

  if (refMs > exp + QR_GRACE_SECONDS * 1000) {
    return {
      error: {
        http: 422,
        code: "QR_EXPIRED",
        message: "El código expiró. Usa el código actualizado.",
      },
    };
  }
  return { sid };
}

// ---------- Marcación ----------
const rejected = (http, code, message) => ({
  kind: "error",
  http,
  code,
  message,
});
const STATUS_MESSAGES = {
  ON_TIME: "Llegaste a tiempo.",
  LATE: "Llegaste con tardanza.",
  ABSENT: "Se registró falta por llegada fuera de tiempo.",
};
const statusFor = (session, refMs) => {
  const minutes = (refMs - Date.parse(session.starts_at)) / 60000;
  return minutes <= ON_TIME_MINUTES
    ? "ON_TIME"
    : minutes <= LATE_MINUTES
      ? "LATE"
      : "ABSENT";
};

function enrolledStudents() {
  const real = db.users
    .filter((u) => u.role === "student")
    .map(({ id, dni, full_name }) => ({ id, dni, full_name }));
  return [...real, ...FAKE_STUDENTS];
}

function attendeeOf(session, student) {
  const record = db.attendance.find(
    (a) => a.session_id === session.id && a.user_id === student.id,
  );
  return {
    student_id: student.id,
    full_name: student.full_name,
    dni: student.dni,
    status: record ? record.status : null,
    marked_at: record ? record.marked_at : null,
    source: record ? record.source || "QR" : null,
  };
}

function simulateArrivals(session) {
  if (process.env.SIMULATE_ARRIVALS === "false") return;

  FAKE_STUDENTS.slice(0, 7).forEach((student, i) => {
    setTimeout(
      () => {
        const current = db.sessions.find((s) => s.id === session.id);
        if (!current || current.status !== "OPEN") return;
        if (
          db.attendance.some(
            (a) => a.session_id === session.id && a.user_id === student.id,
          )
        )
          return;

        db.attendance.push({
          id: nextId("a"),
          user_id: student.id,
          session_id: session.id,
          client_id: null,
          module_name: session.module_name,
          status: statusFor(session, Date.now()),
          session_date: new Date().toISOString().slice(0, 10),
          marked_at: new Date().toISOString(),
          sync_status: "ONLINE",
          justification_status: null,
          source: "QR",
        });
      },
      4000 + i * 6000,
    );
  });
}

function markCore(user, body, { refMs, offline }) {
  const existing = db.attendance.find(
    (a) =>
      body.client_id && a.client_id === body.client_id && a.user_id === user.id,
  );
  if (existing) return { kind: "idempotent", record: existing };

  const credential = resolveCredential(body.qr_payload, refMs);
  if (credential.error) return { kind: "error", ...credential.error };

  const session = db.sessions.find((s) => s.id === credential.sid);
  if (!session)
    return rejected(404, "SESSION_NOT_FOUND", "La sesión no existe.");
  if (!offline && session.status !== "OPEN") {
    return rejected(422, "SESSION_CLOSED", "La sesión no está abierta.");
  }

  if (GEOFENCE.enabled) {
    const lat = Number(body.latitude);
    const lng = Number(body.longitude);
    if (
      !Number.isFinite(lat) ||
      !Number.isFinite(lng) ||
      distanceMeters(lat, lng, GEOFENCE.lat, GEOFENCE.lng) > GEOFENCE.radius
    ) {
      return rejected(
        422,
        "OUT_OF_GEOFENCE",
        "Estás fuera del área del CETPRO EPAE.",
      );
    }
  }

  const duplicate = db.attendance.find(
    (a) => a.user_id === user.id && a.session_id === session.id,
  );
  if (duplicate) return { kind: "duplicate", record: duplicate };

  const status = statusFor(session, refMs);
  const record = {
    id: nextId("a"),
    user_id: user.id,
    session_id: session.id,
    client_id: body.client_id || null,
    module_name: session.module_name,
    status,
    session_date: new Date().toISOString().slice(0, 10),
    marked_at: new Date().toISOString(),
    sync_status: offline ? "OFFLINE_SYNCED" : "ONLINE",
    justification_status: null,
    source: String(body.source || "qr").toUpperCase(),
  };
  db.attendance.push(record);
  return { kind: "created", record };
}

const recordResponse = (r) => ({
  id: r.id,
  status: r.status,
  sync_status: r.sync_status,
  marked_at: r.marked_at,
  module_name: r.module_name,
  message: STATUS_MESSAGES[r.status],
});

const historyItem = (r) => ({
  id: r.id,
  module_name: r.module_name,
  status: r.status,
  session_date: r.session_date,
  marked_at: r.marked_at,
  sync_status: r.sync_status,
  justification_status: r.justification_status,
});

function parseFilters(query) {
  const moduleId = query.module_id || null;
  return {
    month: query.month || null,
    from: query.from || null,
    to: query.to || null,
    status: query.status || null,
    moduleId,
    moduleName: moduleId ? MODULES[Number(moduleId) - 1] || null : null,
  };
}

function filterAttendance(userId, q = {}) {
  return db.attendance.filter(
    (a) =>
      a.user_id === userId &&
      (!q.month || a.session_date.startsWith(q.month)) &&
      (!q.from || a.session_date >= q.from) &&
      (!q.to || a.session_date <= q.to) &&
      (!q.moduleId || a.module_name === q.moduleName) &&
      (!q.status || a.status === q.status),
  );
}

function looksLikeImage(buffer) {
  if (!buffer || buffer.length < 4) return false;
  const jpeg = buffer[0] === 0xff && buffer[1] === 0xd8 && buffer[2] === 0xff;
  const png =
    buffer[0] === 0x89 &&
    buffer[1] === 0x50 &&
    buffer[2] === 0x4e &&
    buffer[3] === 0x47;
  return jpeg || png;
}

// ---------- App ----------
const app = express();
const upload = multer({
  storage: multer.memoryStorage(),
  limits: { fileSize: 5 * 1024 * 1024 },
});

app.use(express.json());
app.use((req, res, next) => {
  const start = Date.now();
  res.on("finish", () =>
    console.log(
      `${req.method} ${req.originalUrl} -> ${res.statusCode} (${Date.now() - start}ms)`,
    ),
  );
  next();
});
app.use((req, res, next) => setTimeout(next, config.latencyMs));

function auth(req, res, next) {
  const header = req.get("authorization") || "";
  const token = header.startsWith("Bearer ") ? header.slice(7) : null;
  const entry = token && db.tokens.get(token);
  if (!entry || entry.exp < Date.now()) {
    return fail(res, 401, "Sesión expirada.", "TOKEN_EXPIRED");
  }

  const user = db.users.find((u) => u.id === entry.userId);
  if (!user) return fail(res, 401, "Sesión inválida.");
  if (user.device_uid && req.get("x-device-uid") !== user.device_uid) {
    return fail(
      res,
      403,
      "Este dispositivo no coincide con el registrado.",
      "DEVICE_MISMATCH",
    );
  }
  req.user = user;
  next();
}

const requireRole = (role) => (req, res, next) =>
  req.user.role === role
    ? next()
    : fail(res, 403, "No tienes permisos para esta acción.", "FORBIDDEN_ROLE");

// --- Auth ---
app.post("/api/v1/auth/login", (req, res) => {
  const { dni, password, device_uid: deviceUid } = req.body || {};
  const user = db.users.find((u) => u.dni === dni && u.password === password);
  if (!user) return fail(res, 401, "DNI o contraseña incorrectos.");
  if (!deviceUid)
    return fail(res, 422, "Falta el identificador del dispositivo.");

  let deviceJustBound = false;
  if (!user.device_uid) {
    user.device_uid = deviceUid;
    deviceJustBound = true;
  } else if (user.device_uid !== deviceUid) {
    return fail(
      res,
      403,
      "Esta cuenta está vinculada a otro dispositivo.",
      "DEVICE_MISMATCH",
    );
  }

  ok(res, {
    ...issueTokens(user),
    user: publicUser(user),
    device_just_bound: deviceJustBound,
  });
});

app.post("/api/v1/auth/refresh", (req, res) => {
  const userId = db.refresh.get((req.body || {}).refresh_token);
  const user = db.users.find((u) => u.id === userId);
  if (!user) return fail(res, 401, "Sesión expirada.", "REFRESH_INVALID");
  if (user.device_uid && req.get("x-device-uid") !== user.device_uid) {
    return fail(
      res,
      403,
      "Este dispositivo no coincide con el registrado.",
      "DEVICE_MISMATCH",
    );
  }

  db.refresh.delete(req.body.refresh_token);
  ok(res, issueTokens(user));
});

app.get("/api/v1/auth/me", auth, (req, res) => ok(res, publicUser(req.user)));
const CLASSROOMS = ["Taller 1", "Lab. 2", "Aula 4", "Aula 5"];
const SCHEDULES = [
  "Lun y Mié 08:00–10:00",
  "Mar y Jue 10:00–12:00",
  "Vie 14:00–18:00",
  "Lun y Vie 16:00–18:00",
];

const moduleInfos = (extra) =>
  MODULES.map((name, i) => ({
    module_id: String(i + 1),
    module_name: name,
    classroom: CLASSROOMS[i],
    schedule: SCHEDULES[i],
    ...extra(),
  }));

app.get("/api/v1/profile", auth, (req, res) => {
  const u = req.user;
  const base = {
    id: u.id,
    dni: u.dni,
    full_name: u.full_name,
    role: u.role,
    email: u.email,
    phone: u.phone || null,
    birth_date: u.birth_date || null,
    address: u.address || null,
    has_photo: Boolean(u.photo),
    photo_updated_at: u.photo_updated_at || null,
  };

  if (u.role === "teacher") {
    return ok(res, {
      ...base,
      teacher: {
        employee_code: "DOC-0047",
        specialty: "Mecánica Automotriz e Informática",
        position: "Docente contratado",
        hired_since: "2021-03-01",
        modules: moduleInfos(() => ({
          student_count: enrolledStudents().length,
        })),
      },
    });
  }

  ok(res, {
    ...base,
    student: {
      student_code: `EPAE-2026-${String(u.id).padStart(4, "0")}`,
      program: "Técnico Profesional",
      cycle: "II Ciclo",
      enrollment_status: "ACTIVE",
      enrolled_since: "2026-03-16",
      modules: moduleInfos(() => ({
        teacher_name: "María Elena Quispe Rojas",
      })),
    },
  });
});

const MAX_PHOTO_BYTES = 2 * 1024 * 1024;

app.get("/api/v1/profile/photo", auth, (req, res) => {
  if (!req.user.photo) return fail(res, 404, "No tienes foto de perfil.");
  res
    .type(req.user.photo[0] === 0xff ? "image/jpeg" : "image/png")
    .send(req.user.photo);
});

app.post("/api/v1/profile/photo", auth, upload.single("photo"), (req, res) => {
  if (!req.file) return fail(res, 422, "Selecciona una imagen.");
  if (!looksLikeImage(req.file.buffer)) {
    return fail(res, 422, "La foto debe ser una imagen JPG o PNG.");
  }
  if (req.file.size > MAX_PHOTO_BYTES) {
    return fail(res, 422, "La foto supera los 2 MB permitidos.");
  }

  req.user.photo = req.file.buffer;
  req.user.photo_updated_at = new Date().toISOString();
  ok(res, { has_photo: true, photo_updated_at: req.user.photo_updated_at });
});

app.delete("/api/v1/profile/photo", auth, (req, res) => {
  req.user.photo = null;
  req.user.photo_updated_at = null;
  res.status(204).end();
});

app.post("/api/v1/auth/logout", auth, (req, res) => {
  db.tokens.delete((req.get("authorization") || "").slice(7));
  res.status(204).end();
});

// --- Sesiones (docente) ---
app.get("/api/v1/sessions", auth, (req, res) => ok(res, db.sessions));

function setSessionStatus(status) {
  return (req, res) => {
    const session = db.sessions.find((s) => s.id === req.params.id);
    if (!session) return fail(res, 404, "La sesión no existe.");
    if (session.status === "CLOSED")
      return fail(res, 409, "La sesión ya fue cerrada.");
    session.status = status;
    if (status === "OPEN") simulateArrivals(session);
    ok(res, session);
  };
}

app.post(
  "/api/v1/sessions/:id/open",
  auth,
  requireRole("teacher"),
  setSessionStatus("OPEN"),
);
app.post(
  "/api/v1/sessions/:id/close",
  auth,
  requireRole("teacher"),
  setSessionStatus("CLOSED"),
);

app.get(
  "/api/v1/sessions/:id/qr-token",
  auth,
  requireRole("teacher"),
  (req, res) => {
    const session = db.sessions.find((s) => s.id === req.params.id);
    if (!session) return fail(res, 404, "La sesión no existe.");
    if (session.status !== "OPEN")
      return fail(res, 409, "La sesión no está abierta.", "SESSION_NOT_OPEN");
    ok(res, issueQr(session.id));
  },
);
app.get(
  "/api/v1/sessions/:id/attendance",
  auth,
  requireRole("teacher"),
  (req, res) => {
    const session = db.sessions.find((s) => s.id === req.params.id);
    if (!session) return fail(res, 404, "La sesión no existe.");
    ok(res, {
      session,
      attendees: enrolledStudents().map((s) => attendeeOf(session, s)),
    });
  },
);

app.put(
  "/api/v1/sessions/:id/attendance/:studentId",
  auth,
  requireRole("teacher"),
  (req, res) => {
    const session = db.sessions.find((s) => s.id === req.params.id);
    if (!session) return fail(res, 404, "La sesión no existe.");
    const student = enrolledStudents().find(
      (s) => s.id === req.params.studentId,
    );
    if (!student)
      return fail(
        res,
        404,
        "El estudiante no está matriculado en esta sesión.",
      );

    const { status, reason } = req.body || {};
    if (!["ON_TIME", "LATE", "ABSENT"].includes(status))
      return fail(res, 422, "Estado inválido.");
    if (!reason || reason.trim().length < 5) {
      return fail(
        res,
        422,
        "Indica el motivo de la corrección (mínimo 5 caracteres).",
      );
    }

    let record = db.attendance.find(
      (a) => a.session_id === session.id && a.user_id === student.id,
    );
    if (record) {
      record.status = status;
      record.source = "TEACHER";
      record.adjust_reason = reason.trim();
    } else {
      record = {
        id: nextId("a"),
        user_id: student.id,
        session_id: session.id,
        client_id: null,
        module_name: session.module_name,
        status,
        session_date: new Date().toISOString().slice(0, 10),
        marked_at: new Date().toISOString(),
        sync_status: "ONLINE",
        justification_status: null,
        source: "TEACHER",
        adjust_reason: reason.trim(),
      };
      db.attendance.push(record);
    }
    ok(res, attendeeOf(session, student));
  },
);

// --- Asistencia ---
app.post(
  "/api/v1/attendance/mark",
  auth,
  requireRole("student"),
  (req, res) => {
    const result = markCore(req.user, req.body || {}, {
      refMs: Date.now(),
      offline: false,
    });

    if (result.kind === "error")
      return fail(res, result.http, result.message, result.code);
    if (result.kind === "duplicate") {
      return fail(
        res,
        409,
        "Ya registraste tu asistencia en esta sesión.",
        "ALREADY_MARKED",
      );
    }
    ok(
      res,
      recordResponse(result.record),
      result.kind === "created" ? 201 : 200,
    );
  },
);

app.post(
  "/api/v1/attendance/sync",
  auth,
  requireRole("student"),
  (req, res) => {
    const records = Array.isArray((req.body || {}).records)
      ? req.body.records
      : [];

    const results = records.map((item) => {
      const captured = Date.parse(item.captured_at);
      const refMs = Number.isFinite(captured)
        ? Math.min(captured, Date.now())
        : Date.now();
      const result = markCore(req.user, item, { refMs, offline: true });

      if (result.kind === "error") {
        return {
          client_id: item.client_id,
          status: "rejected",
          message: result.message,
        };
      }
      if (result.kind === "created")
        return { client_id: item.client_id, status: "synced" };
      return { client_id: item.client_id, status: "duplicate" };
    });

    ok(res, { results });
  },
);

app.get("/api/v1/attendance/history", auth, (req, res) => {
  const page = Math.max(1, Number(req.query.page) || 1);
  const perPage = Math.min(50, Math.max(1, Number(req.query.per_page) || 20));

  const items = filterAttendance(req.user.id, parseFilters(req.query)).sort(
    (a, b) =>
      b.session_date.localeCompare(a.session_date) || b.id.localeCompare(a.id),
  );

  res.json({
    data: items.slice((page - 1) * perPage, page * perPage).map(historyItem),
    meta: {
      current_page: page,
      last_page: Math.max(1, Math.ceil(items.length / perPage)),
    },
  });
});

// --- Reportes ---
app.get("/api/v1/reports/monthly-summary", auth, (req, res) => {
  const filters = parseFilters(req.query);
  const items = filterAttendance(req.user.id, { ...filters, status: null });
  const count = (list) => ({
    on_time: list.filter((a) => a.status === "ON_TIME").length,
    late: list.filter((a) => a.status === "LATE").length,
    absent: list.filter((a) => a.status === "ABSENT").length,
  });

  const modules = MODULES.map((name, i) => ({
    module_id: String(i + 1),
    module_name: name,
    ...count(items.filter((a) => a.module_name === name)),
  })).filter((m) => m.on_time + m.late + m.absent > 0);

  ok(res, {
    period:
      filters.month ||
      (filters.from && filters.to ? `${filters.from}/${filters.to}` : null),
    ...count(items),
    modules,
  });
});

function hashSeed(text) {
  let h = 2166136261;
  for (const c of text) {
    h ^= c.charCodeAt(0);
    h = Math.imul(h, 16777619);
  }
  return h >>> 0;
}

function studentCounts(moduleId, studentId, month) {
  const total = month ? 8 : 30;
  const h = hashSeed(`${moduleId}:${studentId}:${month || "sem"}`);
  const absent = Math.round(total * ((h % 40) / 100));
  const late = Math.round(total * (((h >> 8) % 20) / 100));
  return { on_time: Math.max(0, total - absent - late), late, absent };
}

function moduleOverviewOf(id, name, month) {
  const students = enrolledStudents();
  const sums = students.reduce(
    (acc, s) => {
      const c = studentCounts(id, s.id, month);
      return {
        on_time: acc.on_time + c.on_time,
        late: acc.late + c.late,
        absent: acc.absent + c.absent,
      };
    },
    { on_time: 0, late: 0, absent: 0 },
  );
  return {
    module_id: id,
    module_name: name,
    sessions_held: month ? 8 : 30,
    student_count: students.length,
    ...sums,
  };
}

app.get(
  "/api/v1/reports/teacher/modules",
  auth,
  requireRole("teacher"),
  (req, res) => {
    const month = req.query.month || null;
    ok(
      res,
      MODULES.map((name, i) => moduleOverviewOf(String(i + 1), name, month)),
    );
  },
);

app.get(
  "/api/v1/reports/teacher/modules/:id",
  auth,
  requireRole("teacher"),
  (req, res) => {
    const name = MODULES[Number(req.params.id) - 1];
    if (!name) return fail(res, 404, "El módulo no existe.");
    const month = req.query.month || null;

    ok(res, {
      module: moduleOverviewOf(req.params.id, name, month),
      students: enrolledStudents().map((s) => ({
        student_id: s.id,
        full_name: s.full_name,
        dni: s.dni,
        ...studentCounts(req.params.id, s.id, month),
      })),
    });
  },
);

app.get(
  "/api/v1/reports/justifications",
  auth,
  requireRole("teacher"),
  (req, res) => {
    const from = String(req.query.from || "0000-01-01");
    const to = String(req.query.to || "9999-12-31");

    const items = db.justifications
      .filter((j) => {
        if (j.status === "PENDING" || !j.reviewed_at) return false;
        const day = j.reviewed_at.slice(0, 10);
        return day >= from && day <= to;
      })
      .sort((a, b) => b.reviewed_at.localeCompare(a.reviewed_at))
      .map(reviewItemOf);

    ok(res, items);
  },
);

// --- Justificaciones ---
app.post(
  "/api/v1/justifications",
  auth,
  requireRole("student"),
  upload.single("attachment"),
  (req, res) => {
    const { attendance_id: attendanceId, reason } = req.body || {};
    const record = db.attendance.find(
      (a) => a.id === attendanceId && a.user_id === req.user.id,
    );

    if (!record)
      return fail(res, 404, "No se encontró la asistencia indicada.");
    if (record.status === "ON_TIME")
      return fail(res, 422, "Solo se pueden justificar faltas o tardanzas.");
    if (record.justification_status)
      return fail(res, 409, "Esta asistencia ya tiene una justificación.");
    if (!reason || reason.trim().length < 10) {
      return fail(res, 422, "El motivo debe tener al menos 10 caracteres.");
    }
    if (req.file && !looksLikeImage(req.file.buffer)) {
      return fail(res, 422, "El adjunto debe ser una imagen JPG o PNG.");
    }

    record.justification_status = "PENDING";
    const justification = {
      id: nextId("j"),
      attendance_id: record.id,
      user_id: req.user.id,
      reason: reason.trim(),
      created_at: new Date().toISOString(),
      status: "PENDING",
      review_comment: null,
      reviewed_at: null,
      attachment: req.file ? req.file.buffer : null,
    };
    db.justifications.push(justification);

    ok(
      res,
      {
        id: justification.id,
        attendance_id: justification.attendance_id,
        status: justification.status,
        reason: justification.reason,
        created_at: justification.created_at,
      },
      201,
    );
  },
);
function reviewItemOf(j) {
  const record = db.attendance.find((a) => a.id === j.attendance_id);
  const student = enrolledStudents().find((s) => s.id === j.user_id);
  return {
    id: j.id,
    student: { id: student.id, full_name: student.full_name, dni: student.dni },
    module_name: record.module_name,
    session_date: record.session_date,
    attendance_status: record.status,
    reason: j.reason,
    created_at: j.created_at,
    status: j.status,
    has_attachment: Boolean(j.attachment),
    review_comment: j.review_comment,
    reviewed_at: j.reviewed_at,
  };
}

app.get("/api/v1/justifications", auth, requireRole("teacher"), (req, res) => {
  const status = String(req.query.status || "PENDING").toUpperCase();
  const items = db.justifications
    .filter((j) => j.status === status)
    .sort((a, b) => b.created_at.localeCompare(a.created_at))
    .map(reviewItemOf);
  ok(res, items);
});

app.get(
  "/api/v1/justifications/:id/attachment",
  auth,
  requireRole("teacher"),
  async (req, res) => {
    const justification = db.justifications.find((j) => j.id === req.params.id);
    if (!justification || !justification.attachment) {
      return fail(res, 404, "La justificación no tiene adjunto.");
    }

    try {
      const buffer =
        justification.attachment === "DEMO"
          ? await QRCode.toBuffer("CERTIFICADO MEDICO - DEMO", {
              type: "png",
              width: 480,
              margin: 2,
            })
          : justification.attachment;
      res.type(buffer[0] === 0xff ? "image/jpeg" : "image/png").send(buffer);
    } catch (err) {
      fail(res, 500, "No se pudo generar el adjunto.");
    }
  },
);

app.patch(
  "/api/v1/justifications/:id",
  auth,
  requireRole("teacher"),
  (req, res) => {
    const justification = db.justifications.find((j) => j.id === req.params.id);
    if (!justification) return fail(res, 404, "La justificación no existe.");
    if (justification.status !== "PENDING") {
      return fail(res, 409, "Esta justificación ya fue revisada.");
    }

    const { decision, comment } = req.body || {};
    if (!["APPROVED", "REJECTED"].includes(decision))
      return fail(res, 422, "Decisión inválida.");
    if (decision === "REJECTED" && (!comment || comment.trim().length < 5)) {
      return fail(
        res,
        422,
        "Indica el motivo del rechazo (mínimo 5 caracteres).",
      );
    }

    justification.status = decision;
    justification.review_comment = comment ? comment.trim() : null;
    justification.reviewed_at = new Date().toISOString();

    const record = db.attendance.find(
      (a) => a.id === justification.attendance_id,
    );
    if (record) record.justification_status = decision;

    ok(res, reviewItemOf(justification));
  },
);

// --- Utilidades de desarrollo ---
app.post("/__mock/reset", (req, res) => {
  db = createState();
  res.json({ message: "Estado reiniciado." });
});

app.post("/__mock/config", (req, res) => {
  const { latencyMs, tokenTtlSeconds } = req.body || {};
  if (Number.isFinite(latencyMs)) config.latencyMs = latencyMs;
  if (Number.isFinite(tokenTtlSeconds))
    config.tokenTtlSeconds = tokenTtlSeconds;
  res.json(config);
});

app.get("/__mock/qr/:sessionId", async (req, res) => {
  if (!/^[\w-]+$/.test(req.params.sessionId))
    return fail(res, 400, "Id inválido.");
  const qr = issueQr(req.params.sessionId);
  const svg = await QRCode.toString(qr.token, {
    type: "svg",
    margin: 2,
    width: 320,
  });

  res.type("html").send(
    `<!doctype html><meta charset="utf-8"><meta http-equiv="refresh" content="15">
<title>QR mock</title>
<body style="font-family:sans-serif;text-align:center;padding:24px">
<h2>Sesión ${req.params.sessionId}</h2>${svg}
<p style="font-size:34px;letter-spacing:6px"><b>${qr.manual_code}</b></p>
<p>Se actualiza cada 15 s (vigencia ${QR_TTL_SECONDS} s). La sesión debe estar abierta desde el panel docente.</p>
</body>`,
  );
});

// ---------- Errores ----------
app.use((req, res) => fail(res, 404, "Ruta no encontrada."));
app.use((err, req, res, next) => {
  if (err.code === "LIMIT_FILE_SIZE")
    return fail(res, 422, "La imagen supera los 5 MB permitidos.");
  console.error(err.message);
  fail(res, 500, "Error interno del mock.");
});

app.listen(PORT, "0.0.0.0", () => {
  console.log(`Mock EPAE escuchando en http://localhost:${PORT}`);
  console.log(
    "Estudiante: 12345678 / 123456 | Docente: 87654321 / 123456 | Bloqueado: 11111111 / 123456",
  );
});
