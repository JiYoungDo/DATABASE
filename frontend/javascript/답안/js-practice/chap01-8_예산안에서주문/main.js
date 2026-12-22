// 예산 안에서 주문하기
// 남은 예산으로 커피를 살 수 있는 동안 한 잔씩 주문한다.
const price = 4500;
let budget = 20000;
let cups = 0;

// TODO: while 문으로 예산이 가격 이상인 동안 한 잔씩 주문한다.
//       주문할 때마다 「1잔째 주문, 남은 예산 15500원」 모양으로 출력한다.
while (budget >= price) {
    budget -= price;
    cups++;
    console.log(`${cups}잔째 주문, 남은 예산 ${budget}원`);
}

console.log(`모두 ${cups}잔, 남은 예산 ${budget}원`);
