#include <stdio.h>
#include <stdlib.h>

int *nhapMang (int *n) {
	int *A = (int*)malloc((*n) * sizeof(int));
	if (A == NULL) {
		printf("Loi cap phat bo nho dong!");
		exit(1);
	}
	
	for (int i = 0; i < *n; i++) {
		printf("arr[%d] = ", i);
		scanf("%d", &A[i]);
	}
	return A;
}

int firstMin (int *A, int *n) {
	//Tim gia tri nho nhat
	int min = A[0];
	for (int i = 0; i < *n; i++) {
		if (min > A[i]) min = A[i];
	}
	for (int j = 0; j < *n; j++) {
		if (A[j] == min) return j;
	}
	return 0;
}

void chenXvaoK (int **A, int *n, int x, int k) {
	*A = (int*)realloc(*A, (*n + 1) * sizeof(int));
	if (*A == NULL) {
		printf("Loi cap phat bo nho moi!");
		exit(1);
	}
	
	A[*n] = 0;
	//tao cho trong o phia ben phai
	for (int i = *n; i > k; i--) {
		(*A)[i] = (*A)[i - 1];
	}
	(*A)[k] = x;
	(*n)++;
}

void xoaTrung (int **A, int *n) {
	//So sang 1 so voi tung so con lai cua phan tu
	for (int i = 0; i < *n; i++) {
		for (int j = i + 1; j < *n; j++) {
			if ((*A)[i] == (*A)[j]) {
				for (int k = j; k < *n; k++) {
					(*A)[k] = (*A)[k + 1]; //neu trung => dich chuyen
				}
				(*n)--; j--;
			}
		}
	}
}

int main()
{
	int n;
	printf("Nhap so phan tu mang: ");
	scanf("%d", &n);
	while (n > 30) {
		printf("Khong hop le. Vui long nhap lai: ");
		scanf("%d", &n);
	}
	int *arr = nhapMang(&n);
	for (int i = 0; i < n; i++) {
		printf("| arr[%d] = %2d |", i, arr[i]);
	}
	
	printf("\n\nVi tri dau tien cua so nho nhat: %d", firstMin(arr,&n));
	
	int x, k;
	printf("\n\nNhap gia tri x: ");
	scanf("%d", &x);
	printf("Nhap vi tri muon chen: ");
	scanf("%d", &k);
	while (k < 0 || k >= n) {
		printf("Khong hop le. Vui long nhap lai: ");
		scanf("%d", &k);
	}
	
	chenXvaoK(&arr, &n, x, k);
	printf("Ket qua sau khi chen:\n");
	for (int i = 0; i < n; i++) {
		printf("| arr[%d] = %2d |", i, arr[i]);
	}
	
	xoaTrung(&arr, &n);
	printf("\n\nKet qua sau khi xoa so trung nhau:\n");
	for (int i = 0; i < n; i++) {
		printf("| arr[%d] = %2d |", i, arr[i]);
	}
}

