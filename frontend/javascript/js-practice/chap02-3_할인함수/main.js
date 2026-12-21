// 할인 함수를 만드는 함수
// makeDiscount(rate)는 할인율을 받아 "가격을 받아 할인된 가격을 돌려주는 함수"를 돌려준다.

// TODO: makeDiscount 함수를 작성한다.
const makeDiscount = (rate) => {
    return (price) => price * (1 - rate);
}

// TODO: makeDiscount로 10% 할인 함수, 30% 할인 함수, 반값 함수를 만든다.
const discount10 = makeDiscount(0.1);  
const discount30 = makeDiscount(0.3);
const discount50 = makeDiscount(0.5);


// TODO: 세 함수에 4500을 넣어 아래 기대 출력을 만든다.
console.log(discount10(4500)); // 4050
console.log(discount30(4500)); // 3150
console.log(discount50(4500)); // 2250

