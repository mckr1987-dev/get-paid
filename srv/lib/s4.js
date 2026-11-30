import cds from '@sap/cds';
const LOG = cds.log('s4');

const UNAVAILABLE = 'The invoice system (S/4) is not reachable right now. Please try again in a few minutes.';

// Run any call to S/4: log technical errors, return a safe message to the user
export async function callS4(req, what, call) {
  try {
    return await call();
  } catch (e) {
    LOG.error(`S/4 call failed (${what}):`, e.message);
    return req.reject(503, UNAVAILABLE);
  }
}

// Shortcut for forwarding a read request to a remote service
export const fromS4 = (srv, req) => callS4(req, `read ${req.target.name}`, () => srv.run(req.query));