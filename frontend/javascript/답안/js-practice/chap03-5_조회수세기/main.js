// 메뉴 조회 수 세기
// createViewCounter(menuName)은 호출할 때마다 조회 수를 1 늘리고 「메뉴이름 조회 1회」 문자열을 돌려주는 함수를 돌려준다.
//  - 메뉴마다 조회 수를 따로 센다.

// TODO: createViewCounter 함수를 화살표 함수로 작성한다.
const createViewCounter = (menuName) => {
    let views = 0;
    return () => {
        views++;
        return `${menuName} 조회 ${views}회`;
    };
};

// 아래 코드는 고치지 않는다.
const viewLatte = createViewCounter('카페라떼');
const viewMocha = createViewCounter('카페모카');

console.log(viewLatte());
console.log(viewLatte());
console.log(viewMocha());
console.log(viewLatte());
