// ── API Configuration ─────────────────────────────────
// Change this to your FastAPI server URL
const String kBaseUrl = 'http://localhost:8000';

// Endpoints
const String kEndpointLogin    = '/auth/login';
const String kEndpointSignup   = '/auth/signup';
const String kEndpointLogout   = '/auth/logout';
const String kEndpointMe       = '/auth/me';
const String kEndpointChildren = '/children';
const String kEndpointAlerts   = '/alerts';
const String kEndpointLocation = '/location'; // usage: $kBaseUrl$kEndpointLocation/{child_id}

// Token storage key
const String kTokenKey = 'kidcloud_access_token';
const String kUserKey  = 'kidcloud_user';
