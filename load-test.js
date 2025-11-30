import http from 'k6/http';
import { check, sleep } from 'k6';
export let options = { vus: 50, duration: '30s' };
export default function () {
  let res = http.get('http://localhost:4000/matches?page=1&size=20');
  check(res, { 'status was 200': r => r.status === 200 });
  sleep(1);
}
