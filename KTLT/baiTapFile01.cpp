#include <stdio.h>
#include <stdlib.h>

typedef struct {
	int ngay; int thang; int nam;
}date;

typedef struct {
	char mssv[10];
	char ten[100];
	date ngaySinh;
	float diem;
}SV;

/*-----------------------------------------------*/

void duongThang();
SV readFile (SV S[], int *n);
float diemTB (SV S[], int *n);
int diemTren8 (SV S[], int *n);

/*-----------------------------------------------*/

int main()
{
	int n = 0;
	SV S[30];
	readFile(S, &n);
	duongThang();
	printf("Diem trung binh cua tat ca sinh vien la: %.2f.\n", diemTB(S, &n));
	duongThang();
	printf("Co %d sinh vien co diem TB tren 8.\n", diemTren8(S, &n));
}

/*-----------------------------------------------*/

void duongThang() {
	printf("\n~~~~~~~~~ + ~~~~~~~~~\n\n");
}

/*-----------------------------------------------*/

SV readFile (SV S[], int *n) { //n: so luong sinh vien nhap tu dong tu file
	
	FILE *file;
	int i = 0;
	
	file = fopen("D:\\students.txt","r");
	if (file == NULL) {
		printf("Deo the mo file!\n");
		exit(1);
	}
	
	while (fscanf(file, "%9[^:]:%99[^,],%d/%d/%d;%f\n",
	    S[i].mssv, S[i].ten, &S[i].ngaySinh.ngay, 
	    &S[i].ngaySinh.thang, &S[i].ngaySinh.nam, &S[i].diem) == 6) {
			//in ra de xem ket qua
			printf("%s:%s,%d/%d/%d;%.2f\n",
			S[i].mssv, S[i].ten, S[i].ngaySinh.ngay,
			S[i].ngaySinh.thang, S[i].ngaySinh.nam, S[i].diem);
			i++;
	}
	*n = i;
	fclose(file);
	return S;
}

/*-----------------------------------------------*/

float diemTB (SV S[], int *n) {
	float sum = 0;
	int i;
	for (i = 0; i < *n; i++) {
		sum += S[i].diem;
	}
	return sum/(*n);
}

/*-----------------------------------------------*/

int diemTren8 (SV S[], int *n) {
	int count = 0;
	for (int i = 0; i < *n; i++) {
		if (S[i].diem >= 8) count++;
	}
	return count;
}

