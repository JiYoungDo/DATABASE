// 매장 대기열
const queue = ['세종', '이순신', '신사임당'];
console.log(`대기: ${queue.join(', ')}`);

// TODO 1: '정약용'을 대기열 맨 뒤에 넣는다.
queue.push('정약용');
console.log(`대기: ${queue.join(', ')}`);

// TODO 2: 맨 앞 손님을 대기열에서 꺼내 entered 상수에 담는다.
const entered = queue.shift();
console.log(`입장: ${entered}`);

// TODO 3: '신사임당'의 위치를 찾아 그 자리의 손님 한 명을 대기열에서 지운다.
const cancelIndex = queue.indexOf('신사임당');
queue.splice(cancelIndex, 1);
console.log(`취소 뒤 대기: ${queue.join(', ')}`);

// TODO 4: 원본을 바꾸지 않는 메서드로 앞의 손님 한 명만 담은 새 배열 nextGroup을 만든다.
const nextGroup = queue.slice(0, 1);
console.log(nextGroup, queue.length);
