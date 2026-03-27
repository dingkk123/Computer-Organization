#include "set_associative_cache.h"
#include "string"
#include <map>
#include <vector>
#include <fstream>
using namespace std;

float set_associative(string filename, int way, int block_size, int cache_size)
{
    int total_num = -1;
    int hit_num = 0;
    ifstream in;
    in.open(filename);
    vector <string> address;
    vector <string> con;
    while(!in.eof()) //讀取資料  
    {
        string temp;
        in >> temp;
        address.push_back(temp);
    }
    for(int i =0 ; i<address.size() ; i++) 
    {
        string temp = "";
        while(address[i].length()<8)    address[i]="0"+address[i]; //加0在前面補到8位數  
        for(int j = 0; j<address[i].length() ; j++)
        {
            switch(address[i][j]) //把16進位轉成2進位 
            {
                case '0':
                    temp+="0000";
                    break;
                case '1':
                    temp+="0001";
                    break;
                case '2':
                    temp+="0010";
                    break;
                case '3':
                    temp+="0011";
                    break;
                case '4':
                    temp+="0100";
                    break;
                case '5':
                    temp+="0101";
                    break;
                case '6':
                    temp+="0110";
                    break;
                case '7':
                    temp+="0111";
                    break;
                case '8':
                    temp+="1000";
                    break;
                case '9':
                    temp+="1001";
                    break;
                case 'a':
                    temp+="1010";
                    break;
                case 'b':
                    temp+="1011";
                    break;
                case 'c':
                    temp+="1100";
                    break;
                case 'd':
                    temp+="1101";
                    break;
                case 'e':
                    temp+="1110";
                    break;
                case 'f':
                    temp+="1111";
                    break;
            }
        }
        con.push_back(temp);
    }
    map <string,vector <string> > table; //建立以index為key，vector為value的map，vector是用來當兩個set  
    total_num = con.size();
    int index_num = cache_size/block_size;
    int n = 1;
    int w = 0; //# of index bit
    int a = 6; //# of offset bit
    while(n<index_num)  // get the # of index bit
    {
        n*=2;
        w++;
    }
    int way_2 = 0;
    n = 1;
    while(n<way)
    {
        n*=2;
        way_2++;
    }
    w = w - way_2; //get the # of offset bit
    int tag_num = 32-w-a;
    //cout << way << " " << block_size << " " << cache_size << " " << tag_num << " " << w << " " << a << endl;
    for(int i = 0; i<con.size() ; i++) 
    {
        string tag = con[i].substr(0,tag_num); //get the tag part of the 32-bit address
        string ind = con[i].substr(tag_num,w); //get the index part of the 32-bit address
        if(table.count(ind) == 0) //如果index不在table內
        {
            table[ind] = vector <string> (); //就插入一個新的以index為key，vector為value的資料
            table[ind].push_back(tag); //把tag插入vector 
        }
        else //index在table內 
        {
            bool sign = true;
            for(int j = 0 ; j<table[ind].size() ; j++)
            {
                if(table[ind][j] == tag) //如果index裡的第j個的value為tag 
                {
                    hit_num++;
                    table[ind].erase(table[ind].begin()+j); //去除第j個元素 
                    sign = false;
                }
            }
            if(sign && table[ind].size()>=way)  table[ind].pop_back(); //index為key的vector裡沒有tag，把最後一個元素去除掉(LRU) 
            table[ind].insert(table[ind].begin(),tag); //插入value為tag在key為index的vector 
        }
    }
    /*write your code HERE*/
  
    return (float)hit_num/total_num; //回傳miss rate
}
