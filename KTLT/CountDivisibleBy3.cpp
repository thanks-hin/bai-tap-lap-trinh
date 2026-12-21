#include <stdio.h>

int CountDivisibleBy3 (int A[], int N);

int main()
{
	int n, A[255];
	printf("Nhap so luong phan tu: ");
	scanf("%d",&n);
	while (n <= 0) {
		printf("Vui long nhap lai (N > 0): ");
		scanf("%d",&n);
	}
	for (int i = 0; i < n; i++) {
		printf("Nhap A[%d]: ",i);
		scanf("%d", &A[i]);
	}
	printf("So phan tu chia het cho 3 la: %d",CountDivisibleBy3(A, n));
}


int CountDivisibleBy3 (int A[], int N) {
	if (N == 0) return 0;
	return (A[N - 1] % 3 == 0) + CountDivisibleBy3(A, N - 1);
}
