// 화살표 함수로 바꾸기
// 아래 세 함수 선언문은 고치지 않는다.
function addShot(price) {
    return price + 500;
}

function getLabel(name, price) {
    return `${name} (${price}원)`;
}

function isExpensive(price) {
    return price >= 6000;
}

// TODO: 세 함수와 같은 일을 하는 화살표 함수 addShotArrow, getLabelArrow, isExpensiveArrow를 만든다.
//       중괄호와 return 없이 한 줄로 쓴다.
const addShotArrow = (price) => price + 500;
const getLabelArrow = (name, price) => `${name} (${price}원)`;
const isExpensiveArrow = (price) => price >= 6000;

console.log(addShot(4500), addShotArrow(4500));
console.log(getLabel('카페라떼', 5000), '/', getLabelArrow('카페라떼', 5000));
console.log(isExpensive(6500), isExpensiveArrow(6500));
console.log(isExpensive(3000), isExpensiveArrow(3000));
