#include <stdio.h>
int main()
{
	char ch;
	printf("Nhap vao 1 ky tu: ");
	scanf("%c",&ch);
	if (ch < 'A' || ch > 'z')
		printf("Day khong phai ky tu trong bang chu cai.");
	else
	switch (ch)
	{
		case 'A': case 'I': case 'U': case 'E': case 'O':
		case 'a': case 'i': case 'u': case 'e': case 'o':
			printf("Day la ky tu nguyen am."); break;
		default: printf("Day la ky tu phu am.");
	}
}

