// 주문 번호 이벤트
// 1번부터 15번 주문까지 번호를 확인해 쿠폰을 준다.
//  - 3의 배수이면서 5의 배수: 세트 쿠폰
//  - 3의 배수: 음료 쿠폰
//  - 5의 배수: 디저트 쿠폰
//  - 나머지 번호는 아무것도 출력하지 않는다.
let couponCount = 0;

// TODO: for 문으로 1번부터 15번까지 확인하며 「3번: 음료 쿠폰」 모양으로 출력하고 couponCount를 늘린다.
for(let orderNumber = 1; orderNumber <= 15; orderNumber++) {
    if(orderNumber % 3 === 0 && orderNumber % 5 === 0) {
        console.log(`${orderNumber}번: 세트 쿠폰`);
        couponCount++;
    } else if(orderNumber % 3 === 0) {
        console.log(`${orderNumber}번: 음료 쿠폰`);
        couponCount++;
    } else if(orderNumber % 5 === 0) {
        console.log(`${orderNumber}번: 디저트 쿠폰`);
        couponCount++;
    }
}

console.log(`발급한 쿠폰: ${couponCount}장`);
