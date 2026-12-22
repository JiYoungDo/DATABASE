// 가격 순 정렬
const menus = [
    { menuName: '카페모카', price: 5500 },
    { menuName: '아메리카노', price: 4500 },
    { menuName: '바닐라라떼', price: 5500 },
    { menuName: '에스프레소', price: 4000 },
    { menuName: '녹차라떼', price: 5000 }
];

// TODO 1: menus는 그대로 두고, 가격이 비싼 순서로 정렬한 새 배열 sorted를 만든다.
//         가격이 같으면 이름 오름차순(가나다 순)으로 놓는다.
const sorted = menus.slice().sort((a, b) => {
    if (a.price !== b.price) {
        return b.price - a.price;
    }
    return a.menuName < b.menuName ? -1 : 1;
});

console.log(sorted.map((menu) => `${menu.menuName} ${menu.price}`).join(' > '));
console.log(`원본 첫 메뉴: ${menus[0].menuName}`);

// TODO 2: find로 가격이 4500원 이하인 첫 메뉴를 sorted에서 찾아 이름을 출력한다.
const cheap = sorted.find((menu) => menu.price <= 4500);
console.log(cheap.menuName);

// TODO 3: findIndex로 '녹차라떼'가 sorted에서 몇 번째 인덱스인지 출력한다.
console.log(sorted.findIndex((menu) => menu.menuName === '녹차라떼'));
