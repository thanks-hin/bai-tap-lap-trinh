#include <stdio.h>

int SumGreaterThanX (int A[], int N, int X);

int main()
{
	int A[255], n, x;
	do {
	printf("Nhap so phan tu: ");
	scanf("%d", &n);
	} while (n <= 0);
	printf("Nhap so can duoc so sanh (X): ");
	scanf("%d", &x);
	for (int i = 0; i < n; i++) {
		printf("A[%d] = ", i);
		scanf("%d", &A[i]);
	}
	printf("Tong cac so lon hon %d la: %d", x, SumGreaterThanX(A, n, x));
}

int SumGreaterThanX (int A[], int N, int X) {
	if (N == 0) return 0;
	int giaTriHienTai = (A[N - 1] > X)? A[N - 1] : 0;
	return giaTriHienTai + SumGreaterThanX(A, N - 1, X);
}

