// 할인 가격과 평점 계산
const price = 5300;
const discountRate = 0.15;
const ratings = [4.5, 3.8, 5, 4.2, 3.9];

const discounted = price * (1 - discountRate);
console.log(`할인 계산 값: ${discounted}`);

// TODO 1: discounted를 100원 단위로 버림, 반올림, 올림한 값을 각각 구해 출력한다.
//         모양: 「버림 4500원 / 반올림 4500원 / 올림 4600원」
const floorPrice = Math.floor(discounted / 100) * 100;
const roundPrice = Math.round(discounted / 100) * 100;
const ceilPrice = Math.ceil(discounted / 100) * 100;
console.log(`버림 ${floorPrice}원 / 반올림 ${roundPrice}원 / 올림 ${ceilPrice}원`);

// TODO 2: ratings의 평균을 소수 둘째 자리에서 반올림해 「평균 평점 4.3」 모양으로 출력한다.
const average = ratings.reduce((sum, rating) => sum + rating, 0) / ratings.length;
console.log(`평균 평점 ${average.toFixed(1)}`);

// TODO 3: reduce와 Math.max, Math.min으로 가장 높은 평점과 가장 낮은 평점을 구해 출력한다.
const best = ratings.reduce((max, rating) => Math.max(max, rating));
const worst = ratings.reduce((min, rating) => Math.min(min, rating));
console.log(`최고 ${best}, 최저 ${worst}`);
