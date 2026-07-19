SET PROCEDURE TO C:\RSGL\RSGLSYS\RSGLPROC &&.FOX
DO 初始

DIMENSION TOP(8,2)
TOP(1,1)="系    统"
TOP(2,1)="人员记录"
TOP(3,1)="人员名单"
TOP(4,1)="人员流动"
TOP(5,1)="考    勤"
TOP(6,1)="人员统计"
TOP(7,1)="部门编制"
TOP(8,1)="其    他"
TOP(1,2)="在此您可以设置打印与否,或在必要时退出系统."
TOP(2,2)="在此您可以方便地进行人员记录的查询和修改."
TOP(3,2)="在此您可显示或打印按部门级别或部门编号分的人员名单."
TOP(4,2)="在此您可对人员的新进、离职或调动进行操作."
TOP(5,2)="在此您可对每月的人员考勤进行操作,亦可显示月份或年度的考勤报告"
TOP(6,2)="在此您可获得每月人员流动统计表以及公司现有人员统计表."
TOP(7,2)="在此您可方便地查询、增加、取消部门编制."
TOP(8,2)="在此您可查看到帮助信息以及关于...."
DIMENSION XT(2)
XT(1)="打印"
XT(2)="退出"
DIMENSION RYJL(2)
RYJL(1)="查询"
RYJL(2)="修改"
DIMENSION RYMD(2)
RYMD(1)="按部门级别分人员名单"
RYMD(2)="按部门编号分人员名单"
DIMENSION RYLD(3)
RYLD(1)="新进"
RYLD(2)="离职"
RYLD(3)="调动"
DIMENSION KQ(3)
KQ(1)="月份人员考勤操作"
KQ(2)="月份人员考勤报告"
KQ(3)="年度人员考勤报告"
DIMENSION RYTJ(2)
RYTJ(1)="月份人员流动统计表"
RYTJ(2)="公司现有人员统计表"
DIMENSION BMBZ(3)
BMBZ(1)="查询"
BMBZ(2)="增加"
BMBZ(3)="取消"
DIMENSION QT(2)
QT(1)="帮助信息"
QT(2)="关于... "
C=1
R=1

DO WHILE .T.
 DO 操作初始
 MENU BAR TOP,8
 MENU 1,XT,2,2
 MENU 2,RYJL,2,2
 MENU 3,RYMD,2,2 
 MENU 4,RYLD,3,3
 MENU 5,KQ,3,3
 MENU 6,RYTJ,2,2
 MENU 7,BMBZ,3,3
 MENU 8,QT,2,2
 SET COLOR TO GR+/G,N/W,BG
 READ MENU BAR TO C,R SAVE
 SET COLOR TO G+/B+,N/W,BG
 DO CASE
    CASE C=1
      SET PROCEDURE TO C:\RSGL\RSGLSYS\RSGLMEN1
      DO CASE 
         CASE R=1
           DO 打印
         CASE R=2
           DO 退出 
           EXIT
      ENDCASE
    CASE C=2
      SET PROCEDURE TO C:\RSGL\RSGLSYS\RSGLMEN1
      DO CASE
         CASE R=1
           DO 查询修改 WITH "查询2" &&人员记录之查询
         CASE R=2
           DO 查询修改 WITH "修改"
      ENDCASE
    CASE C=3
      SET PROCEDURE TO C:\RSGL\RSGLSYS\RSGLMEN1
      DO CASE
         CASE R=1
           DO 级别名单 &&按级别分人员名单
         CASE R=2
           DO 编号名单 &&按编号分人员名单 
      ENDCASE
    CASE C=4
      SET PROCEDURE TO C:\RSGL\RSGLSYS\RSGLMEN1
      DO CASE 
         CASE R=1
           DO 新进
         CASE R=2
           DO 离职
         CASE R=3
           DO 调动
      ENDCASE
    CASE C=5
      SET PROCEDURE TO C:\RSGL\RSGLSYS\RSGLMEN2
      DO CASE
         CASE R=1
           DO 月考操 &&月份人员考勤操作
         CASE R=2
           DO 月考报 &&月份人员考勤报告
         CASE R=3
           DO 年考报 &&年度人员考勤报告
      ENDCASE
    CASE C=6
      SET PROCEDURE TO C:\RSGL\RSGLSYS\RSGLMEN2
      DO CASE 
         CASE R=1
           DO 流动统计 &&月份人员流动统计表
         CASE R=2
           DO 现有人员 &&公司现有人员统计表
      ENDCASE
    CASE C=7
      SET PROCEDURE TO C:\RSGL\RSGLSYS\RSGLMEN1
      DO CASE 
         CASE R=1
           DO 查询7 &&部门编制之查询
         CASE R=2
           DO 增加   
         CASE R=3
           DO 取消
      ENDCASE
    CASE C=8
      SET PROCEDURE TO C:\RSGL\RSGLSYS\RSGLMEN2
      DO CASE
         CASE R=1
           DO 帮助信息
         CASE R=2
           DO 关于 &&关于...
      ENDCASE
 ENDCASE
 SET PROCEDURE TO C:\RSGL\RSGLSYS\RSGLPROC &&.FOX
 DO 操作结束
ENDDO
SET PROCEDURE TO C:\RSGL\RSGLSYS\RSGLPROC 
DO 结束
SET PROCEDURE TO
RETURN
