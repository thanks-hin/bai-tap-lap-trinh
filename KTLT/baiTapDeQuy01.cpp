#include <stdio.h>

int tongChanDeQuy (int B[], int m) {
	if (m == 0) return 0;
	int phtu_truoc = B[m - 1]; //duyet cac so truoc so hien tai => n - 1
	return ((phtu_truoc % 2 == 0)? phtu_truoc : 0) + tongChanDeQuy(B,m - 1);
	//Neu so do chan => lay so do cong vao tong
}

int main()
{
	int B[20], m, i = 0;
	printf("Nhap so luong phan tu: ");
	scanf("%d", &m);
	printf("B[0 -> %d]", m - 1);
	while (i < m) {
		scanf("%d", &B[i]);
		i++;
	}
	int tongchan = tongChanDeQuy(B, m);
	printf("Tong cac so chan: %d\n", tongchan);
}

