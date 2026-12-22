// 중복 주문 정리
const orders = ['아메리카노', '카페라떼', '아메리카노', '녹차라떼', '카페라떼', '카페모카'];

// TODO 1: orders에서 처음 나온 메뉴만 순서대로 담은 새 배열 uniqueMenus를 만든다.
//         빈 배열에서 시작해 for...of와 includes를 쓴다.
const uniqueMenus = [];
for (const menuName of orders) {
    if (!uniqueMenus.includes(menuName)) {
        uniqueMenus.push(menuName);
    }
}

console.log(uniqueMenus);
console.log(`겹친 주문 ${orders.length - uniqueMenus.length}건`);

// TODO 2: '카페라떼'가 orders에서 처음 나온 위치와 마지막으로 나온 위치를 출력한다.
console.log(orders.indexOf('카페라떼'), orders.lastIndexOf('카페라떼'));

console.log(orders.length);
