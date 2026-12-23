// 사이즈별 가격
// getPrice(basePrice, size, quantity)는 한 잔 가격에 사이즈를 반영하고 수량을 곱한 값을 돌려준다.
//  - size: 'S'는 300원 빼기, 'R'은 그대로, 'L'은 500원 더하기
//  - size를 넘기지 않으면 'R', quantity를 넘기지 않으면 1로 계산한다.

// TODO: getPrice 함수를 함수 선언문으로 작성한다.
function getPrice(basePrice, size, quantity) {
    if (size === undefined) {
        size = 'R';
    }
    if (quantity === undefined) {
        quantity = 1;
    }

    let price = basePrice;
    if (size === 'S') {
        price -= 300;
    } else if (size === 'L') {
        price += 500;
    }

    return price * quantity;
}   

// 아래 코드는 고치지 않는다.
console.log(getPrice(4500));
console.log(getPrice(4500, 'L'));
console.log(getPrice(4500, 'S', 3));
console.log(getPrice(4500, undefined, 2));
