// 영수증 만들기
// 메뉴 가격표 (메뉴 이름: 가격)
const priceList = {
    열무김치라떼: 4500,
    우럭스무디: 5000,
    홍어마카롱: 9000,
    정어리빙수: 10000
};

// 주문 (메뉴 이름: 수량)
const order = {
    열무김치라떼: 2,
    홍어마카롱: 1,
    정어리빙수: 3
};

// TODO: 주문한 메뉴마다 「메뉴 x 수량 = 금액원」 한 줄을 출력한다. 가격은 priceList에서 찾는다.
let total =0;
let count =0;

for(const menu in order){
    const quantity = order[menu];
    const price = priceList[menu];
    const amount = quantity * price;
    console.log(`${menu} x ${quantity} = ${amount}원`);
    total += amount;
    count += quantity;
}



// TODO: 주문한 메뉴 종류 수와 합계를 마지막 줄에 출력한다.

console.log(`총 주문 수량: ${count}, 총 합계: ${total}원`); 
