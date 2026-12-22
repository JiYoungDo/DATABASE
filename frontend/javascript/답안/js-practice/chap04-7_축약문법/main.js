// 축약 문법으로 객체 만들기
const menuName = '녹차라떼';
const menuPrice = 5000;
const optionKey = 'iceLevel';

// TODO: 아래 조건으로 menu 객체를 만든다.
//  - menuName, menuPrice는 프로퍼티 값 단축 구문으로 넣는다.
//  - optionKey 변수에 담긴 이름을 키로, '얼음 적게'를 값으로 넣는다. 계산된 프로퍼티 이름을 쓴다.
//  - getLabel()은 메서드 축약 표현으로 쓰고 「녹차라떼 5000원」 모양의 문자열을 돌려준다.
const menu = {
    menuName,
    menuPrice,
    [optionKey]: '얼음 적게',
    getLabel() {
        return `${this.menuName} ${this.menuPrice}원`;
    }
};

// 아래 코드는 고치지 않는다.
console.log(menu.getLabel());
console.log(menu.iceLevel);
console.log(Object.keys(menu));
