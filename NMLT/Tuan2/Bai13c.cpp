#include <stdio.h>
int main()
{
	//khai bao bien kieu nguyen
	int mark;
	//in ra man hinh 'Your mark: '
	printf("Your mark: ");
	//nhap gia tri mark
	scanf("%d",&mark);
	//neu gia tri mark > 8 = true  => in ra '500000'
	//neu gia tri mark > 8 = false => in ra '0'
	(mark >8)? printf("500000") : printf("0");
	getchar(); getchar();
	return 0;
}

