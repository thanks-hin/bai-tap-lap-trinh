#include <stdio.h>
#include <stdlib.h>

void duongThang();
void inMaTran (int **matrix, int *m, int *n);
int **nhapMaTran (int *m, int *n);
int tongCheoChinh (int **matrix, int *m, int *n);
int timMax (int **matrix, int *m, int *n);
void isSoAm (int **matrix, int *m, int *n);

int main()
{
	int m, n;
	printf("Nhap m hang: ");
	scanf("%d", &m);
	printf("Nhap n cot: ");
	scanf("%d", &n);
	int **matrix = nhapMaTran(&m,&n);
	inMaTran(matrix,&m,&n);
	
	duongThang();
	
	printf("Tinh tong cac phan tu tren duong cheo chinh cua ma tran:\n");
	if (tongCheoChinh(matrix, &m, &n) == 0) {
		printf(" => Ma tran khong phai hinh vuong, khong co duong cheo chinh.");
	}
	else printf(" => Tong cac phan tu la: %d", tongCheoChinh(matrix, &m, &n));
	
	duongThang();
	
	int max = timMax(matrix, &m, &n);
	printf("Phan tu lon nhat la: %d", max);
	
	duongThang();
	
	printf("Trong ma tran co so am khong?\n");
	isSoAm(matrix, &m, &n);
}

/*----------------------------*/
void duongThang() {
	printf("\n\n~~~~~~~~~ + ~~~~~~~~~\n\n");
}

/*----------------------------*/
int **nhapMaTran (int *m, int *n) {
	int **matrix = (int**)malloc((*m) * sizeof(int*)); //cap phat bo nho cho hang
	
	if (matrix == NULL) {
		printf("Loi cap phat bo nho dong!\n");
		exit(1);
	}
	
	for (int i = 0; i < *m; i++) {
		matrix[i] = (int*)malloc((*n) * sizeof(int)); //cap phat bo nho cho tung cot
		if (matrix == NULL) {
			printf("Cap-phat-bo-nho-hang is not Cap-phat-ing");
			exit(1);
		}
	}
	
	for (int i = 0; i < *m; i++) { //h ng
		for (int j = 0; j < *n; j++) { //c t
			printf("Matrix[%d][%d]: ", i, j);
			scanf("%d", &matrix[i][j]);
		}
	}
	return matrix;
}

/*----------------------------*/
void inMaTran (int **matrix, int *m, int *n) {

	
	for (int i = 0; i < *m; i++) {
		for (int j = 0; j < *n; j++) {
			printf("%4d", matrix[i][j]);
		}
		if (i != *m - 1)
		printf("\n");
	}
}

/*----------------------------*/
int tongCheoChinh (int **matrix, int *m, int *n) {
	if (*m != *n) return 0;
	int tong = 0;
	for (int i = 0; i < *m; i++) {
		tong += matrix[i][i];	
	}
	return tong;
}

/*----------------------------*/
int timMax (int **matrix, int *m, int *n) {
	int max = matrix[0][0];
	for (int i = 0; i < *m; i++) {
		for (int j = 0; j < *n; j++) {
			if (matrix[i][j] > max) max = matrix[i][j];
		}
	}
	return max;
}

/*----------------------------*/
void isSoAm (int **matrix, int *m, int *n) {
	int count = 0;
	for (int i = 0; i < *m; i++) {
		for (int j = 0; j < *n; j++) {
			if (matrix[i][j] < 0) count++;
		}
	}
	if (count != 0)
	printf(" => Co %d so am\n", count);
	else printf(" => Deo co so am nao ca\n");
}
