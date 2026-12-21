#include <stdio.h>
int main()
{
	//khai bao bien kieu nguyen
	int mark;
	int reward;
	//in ra man hinh 'Your mark: '
	printf("Your mark: ");
	//nhap gia tri mark
	scanf("%d",&mark);
	//neu gia tri mark > 8 = true  => reward = 500000
	//neu gia tri mark > 8 = false => reward = 0
	reward = mark>8? 500000:0;
	//in ra man hinh 'Reward: gia tri reward'
	printf("Reward: %d\n",reward);
	getchar(); getchar();
	return 0;
}

