#include <stdio.h>
int main()
{
	int so,hang_chuc,hang_don_vi;
	printf("Nhap so co 2 chu so: ");
	scanf("%d",&so);
	hang_don_vi= so%10;
	hang_chuc= so/10;
	switch (hang_chuc)
	{
		case 1: printf("Muoi "); break;
		case 2: printf("Hai muoi "); break;
		case 3: printf("Ba muoi "); break;
		case 4: printf("Bon muoi "); break;
		case 5: printf("Nam muoi "); break;
		case 6: printf("Sau muoi "); break;
		case 7: printf("Bay muoi "); break;
		case 8: printf("Tam muoi "); break;
		case 9: printf("Chin muoi "); break;
		default: printf("");
	}
	switch (hang_don_vi)
	{
		case 0: break;
		case 1: printf("mot"); break;
		case 2: printf("hai"); break;
		case 3: printf("ba"); break;
		case 4: printf("bon"); break;
		case 5: printf("lam"); break;
		case 6: printf("sau"); break;
		case 7: printf("bay"); break;
		case 8: printf("tam"); break;
		case 9: printf("chin"); break;
		default: printf("");
	}
}

