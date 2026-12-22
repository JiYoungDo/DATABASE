// 스탬프 카드
// createStampCard(goal)은 stamp, getCount 두 함수를 가진 객체를 돌려준다.
//  - stamp(): 도장을 하나 찍고 「도장 1개, 2개 남음」 모양으로 출력한다.
//  - 도장이 goal개가 되면 「무료 음료 쿠폰 발급」을 출력하고 도장 수를 0으로 되돌린다.
//  - getCount(): 지금 도장 수를 돌려준다.
//  - 도장 수는 함수 밖에서 읽거나 바꿀 수 없어야 한다.

// TODO: createStampCard 함수를 작성한다.
function createStampCard(goal) {
    let count = 0;

    function stamp() {
        count++;
        if (count === goal) {
            console.log('무료 음료 쿠폰 발급');
            count = 0;
            return;
        }
        console.log(`도장 ${count}개, ${goal - count}개 남음`);
    }

    function getCount() {
        return count;
    }

    return { stamp: stamp, getCount: getCount };
}

// 아래 코드는 고치지 않는다.
const card = createStampCard(3);
card.stamp();
card.stamp();
card.stamp();
card.stamp();
console.log(`지금 도장: ${card.getCount()}개`);
console.log(`밖에서 count 읽기: ${card.count}`);
