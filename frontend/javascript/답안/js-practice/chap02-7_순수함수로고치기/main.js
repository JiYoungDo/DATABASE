// 순수 함수로 고치기
// 결제 금액의 5%를 포인트로 적립한다.
// 아래 addPoint는 함수 밖의 변수 point를 직접 바꾼다.
let point = 0;

function addPoint(amount) {
    point += amount * 0.05;
}

addPoint(10000);
addPoint(4000);
console.log(`addPoint 결과: ${point}점`);

// TODO: 지금 포인트와 결제 금액을 받아 새 포인트를 돌려주는 순수 함수 calcPoint를 화살표 함수로 만든다.
//       calcPoint는 함수 밖의 변수를 읽거나 바꾸지 않는다.
const calcPoint = (currentPoint, amount) => currentPoint + amount * 0.05;

// 아래 코드는 고치지 않는다.
let myPoint = 0;
myPoint = calcPoint(myPoint, 10000);
myPoint = calcPoint(myPoint, 4000);
console.log(`calcPoint 결과: ${myPoint}점`);
console.log(calcPoint(0, 10000) === calcPoint(0, 10000));
