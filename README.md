# SW설계 과제 2 - 좌석 예약 서비스

## 실행 환경
- Ubuntu 24.04.4 LTS
- Docker
- nginx
- Python Flask
- pytest
- GitHub Actions
- GitHub Container Registry

## API
- GET /health : 서비스 상태와 버전 반환
- GET /seats : 좌석 목록 반환

v0.2.0에서는 SHOW_FLOOR 환경변수로 floor 정보 표시 여부를 제어한다.

## 테스트
source .venv/bin/activate
pytest

## Blue / Green 구성
- Blue: v0.1.0 / port 5001
- Green: v0.2.0 / port 5002
- nginx: port 8080

## Blue → Green 전환
./switch.sh

Green의 /health를 먼저 확인하고 정상일 때 nginx 연결 대상을 Green으로 변경한다.

## Rollback
./rollback.sh

문제가 발생하면 nginx 연결 대상을 다시 Blue로 변경한다.

## 연속 요청 실험 결과
- Blue/Green 전환: SUCCESS=100, FAIL=0
- 같은 포트 교체: SUCCESS=75, FAIL=25

## Rollback 결과
- Rollback time: 140ms
- Rollback 후 버전: v0.1.0

## Feature Flag
동일한 v0.2.0 이미지에 환경변수만 다르게 적용하였다.

- SHOW_FLOOR=false : floor 정보 없음
- SHOW_FLOOR=true : floor 정보 표시

## GitHub Actions 결과
- v0.1.0 : Success
- v0.2.0 : Success
- v0.3.0-fail : Failure

테스트가 실패하면 build-and-push 단계가 실행되지 않아 실패한 버전의 이미지는 배포되지 않는다.
