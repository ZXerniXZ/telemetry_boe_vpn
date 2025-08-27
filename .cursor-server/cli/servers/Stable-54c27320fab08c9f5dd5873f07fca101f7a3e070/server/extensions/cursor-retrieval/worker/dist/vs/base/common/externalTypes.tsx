export type { SetStoreFunction } from '../../../external/solid/store.js';
export type { PlainMessage } from '../../../external/bufbuild/protobuf.js';
export type { MessageType } from '../../../external/bufbuild/protobuf.js';
export { Message } from '../../../external/bufbuild/protobuf.js';
export type {
	AnyMessage,
	MethodInfo,
	PartialMessage,
	ServiceType,
} from '../../../external/bufbuild/protobuf.js';

const INT32_MIN = -(2 ** 31);
const INT32_MAX = 2 ** 31 - 1;
export function clampInt32(n: number): number {
	if (n < INT32_MIN) {
		return INT32_MIN;
	}
	if (n > INT32_MAX) {
		return INT32_MAX;
	}
	return n;
}
