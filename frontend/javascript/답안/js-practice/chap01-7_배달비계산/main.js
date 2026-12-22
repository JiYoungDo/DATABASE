// 배달비 계산
// 배달비 규칙
//  - 주문 금액이 20000원 이상이면 무료
//  - 회원이면서 주문 금액이 15000원 이상이면 무료
//  - 그 밖에는 거리가 3km 이하이면 2000원, 3km보다 멀면 3000원
const amount = 16000;
const isMember = true;
const distance = 4;

// TODO 1: 배달비가 무료인지를 논리 연산자로 판단해 isFree 상수에 담는다.
const isFree = amount >= 20000 || (isMember && amount >= 15000);

// TODO 2: isFree와 distance로 배달비를 구해 deliveryFee 상수에 담는다. 삼항 연산자를 쓴다.
const deliveryFee = isFree ? 0 : distance <= 3 ? 2000 : 3000;

console.log(`주문 금액: ${amount}원, 회원: ${isMember}, 거리: ${distance}km`);
console.log(`배달비: ${deliveryFee}원`);
console.log(`결제 금액: ${amount + deliveryFee}원`);
