// 메뉴 사본 만들기
// 원본 메뉴는 그대로 두고, 가격만 바꾼 행사용 메뉴를 만들려고 한다.
const menu = { menuName: '카페라떼', menuPrice: 4500, categoryName: '커피' };

// TODO: 아래 「const eventMenu = menu;」 줄을 고쳐, menu의 프로퍼티를 옮겨 담은 새 객체를 eventMenu에 담는다.
//       for...in으로 프로퍼티를 하나씩 옮긴다.
const eventMenu = {};
for (const key in menu) {
    eventMenu[key] = menu[key];
}

// 아래 코드는 고치지 않는다.
eventMenu.menuPrice = 3500;
console.log(`원본 가격: ${menu.menuPrice}원`);
console.log(`행사 가격: ${eventMenu.menuPrice}원`);
console.log(`같은 객체인가: ${menu === eventMenu}`);
