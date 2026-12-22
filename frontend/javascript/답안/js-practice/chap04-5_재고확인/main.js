// 재고 확인
// 메뉴 이름이 키, 남은 수량이 값인 객체이다.
const stock = {
    아메리카노: 3,
    카페라떼: 0,
    바닐라라떼: 5,
    녹차라떼: 0
};

// TODO 1: for...in으로 남은 수량이 0인 메뉴를 「품절: 카페라떼」 모양으로 출력한다.
for (const menuName in stock) {
    if (stock[menuName] === 0) {
        console.log(`품절: ${menuName}`);
    }
}

// TODO 2: Object.keys로 메뉴 수를 구해 「메뉴 4종」을 출력한다.
console.log(`메뉴 ${Object.keys(stock).length}종`);

// TODO 3: Object.values와 for...of로 남은 수량을 모두 더해 「전체 재고 8개」를 출력한다.
let total = 0;
for (const count of Object.values(stock)) {
    total += count;
}
console.log(`전체 재고 ${total}개`);

// TODO 4: 'bagel'이라는 키가 stock에 있는지 in 연산자로 확인해 출력한다.
console.log('bagel' in stock);
