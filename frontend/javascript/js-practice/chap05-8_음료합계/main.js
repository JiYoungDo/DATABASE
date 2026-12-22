// 음료 주문 합계
const orderItems = [
    { menuName: '아메리카노', category: '음료', price: 4500, quantity: 2 },
    { menuName: '치즈케이크', category: '디저트', price: 6000, quantity: 1 },
    { menuName: '카페라떼', category: '음료', price: 5000, quantity: 1 },
    { menuName: '마들렌', category: '디저트', price: 2500, quantity: 3 }
];

// TODO 1: filter로 category가 '음료'인 항목만 담은 drinks 배열을 만든다.


// TODO 2: map으로 drinks의 각 항목을 「아메리카노 x 2」 모양의 문자열로 바꾼 lines 배열을 만든다.

console.log(lines);

// TODO 3: reduce로 drinks의 가격 x 수량을 모두 더해 drinkTotal에 담는다.

console.log(`음료 합계: ${drinkTotal}원`);

// TODO 4: some으로 수량이 3개 이상인 항목이 있는지, every로 모든 가격이 2000원 이상인지 출력한다.

