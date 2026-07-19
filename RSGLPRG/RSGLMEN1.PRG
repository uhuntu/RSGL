PROCEDURE 打印
IF DISP1="SCREEN"
   DISP1="PRINT"
ELSE
   DISP1="SCREEN"
ENDIF
RETURN
PROCEDURE 退出
RETURN
PROCEDURE 查询2
IF DISP1="PRINT"
   SET PRINT ON
   SET DEVICE TO PRINT
ENDIF
SET INTENSITY OFF
DO C:\RSGL\RSGLFMT\RYJL.FMT 
SET INTENSITY ON
@0,0 SAY ""
WAIT ""
RETURN
PROCEDURE 修改
SET FORMAT TO C:\RSGL\RSGLFMT\RYJL.FMT
EDIT RECORD(RECNO())
SET FORMAT TO
IF READKEY()>=0 .AND. READKEY()<=36
   RETURN
ENDIF
SET ORDER TO 2
REINDEX
RETURN
PROCEDURE 级别名单
BMJB=" "
SELECT 2
USE C:\RSGL\RSGLDBF\BMJB.DBF
DO WHILE .T.
   BMJB=对话框("部门级别(A~Z):",BMJB,"@A !","")
   IF BMJB=" "
      RETURN
   ENDIF
   LOCATE ALL FOR 部门级别=BMJB
   IF .NOT. FOUND()
      TMP1=对话框("该级别部门未定义,请另输一个."," ","","")
      BMJB=" "
      LOOP
   ENDIF
   EXIT
ENDDO
IF DISP1="PRINT"
   SET PRINT ON
   SET DEVICE TO PRINT
ENDIF
USE
SELECT 1
SET ORDER TO 2
GO TOP
COUNT ALL FOR 部门级别=BMJB TO TMP2
GO TOP
DIMENSION LSBMDIM(TMP2)
TMP1=1
LOCATE ALL FOR 部门级别=BMJB
DO WHILE 部门级别=BMJB
   LSBH=隶属编号
   TMP3=RECNO()
   LOCATE ALL FOR 部门编号=LSBH
   LSBMDIM(TMP1)=部门名称
   IF LSBH="000"
      LSBMDIM(TMP1)="公司"+SPACE(6)
   ENDIF
   GO TMP3
   SKIP
   TMP1=TMP1+1
ENDDO
SELECT 3
SET ORDER TO 2
GO TOP
SELECT 1
SET ORDER TO 2
GO TOP
LOCATE ALL FOR 部门级别=BMJB
CLEAR
TMP1=1
TMP4=0
TMP5=0
@0,(80-4)/2 SAY BMJB+" 级"
?
?
DO WHILE .NOT. EOF()
   BMMC=部门名称
   BMBH=部门编号
   @ROW(),(80-28)/2 SAY BMMC+"(隶属: "+LSBMDIM(TMP1)+")"
   ?
   ?
   TMP3=0
   SELECT 3
   LOCATE ALL FOR 部门编号=BMBH
   DO WHILE .NOT. EOF()
      @ROW(),MOD(TMP3*20,80) SAY 工号+" "+姓名
      TMP3=TMP3+1
      IF MOD(TMP3*20,80)=0
         ?
      ENDIF
      CONTINUE
   ENDDO
   ?
   ?"部门人员总数: ",TMP3
   ?
   ?
   WAIT ""
   TMP4=TMP4+TMP3 
   TMP5=TMP5+TMP3
   SELECT 1
   CONTINUE     
   IF TMP1=TMP2 
      ?"隶属"+RTRIM(LSBMDIM(TMP1))+"的部门人员总数: ",TMP5
      ?
      WAIT ""
      TMP5=0
   ELSE
      IF LSBMDIM(TMP1+1)#LSBMDIM(TMP1)
         ?"隶属"+RTRIM(LSBMDIM(TMP1))+"的部门人员总数: ",TMP5
         ?
         WAIT ""
         TMP5=0
      ENDIF
   ENDIF
   TMP1=TMP1+1
ENDDO
?BMJB+" 级人员总数: ",TMP4
WAIT ""
CLEAR
RETURN
PROCEDURE 编号名单 &&按部门编号分人员名单
BMMC=SPACE(10)
BMBH="   "
SELECT 1
SET ORDER TO 1
GO TOP
DO WHILE .T.
   BMBH=对话框("部门编号(查询[?  ]):",BMBH,"","")
   IF BMBH="   "
      RETURN
   ENDIF
   IF BMBH="?  "
      DO 查询部门 WITH " ","   ",SPACE(10),BMBH
      LOOP
   ENDIF
   LOCATE ALL FOR 部门编号=BMBH
   IF .NOT. FOUND()
      TMP1=对话框("该部门不存在,请再输一遍."," ","","")
      BMBH="   "
      LOOP
   ENDIF
   BMMC=部门名称
   EXIT
ENDDO
IF DISP1="PRINT"
   SET PRINT ON
   SET DEVICE TO PRINT
ENDIF
SELECT 3
SET ORDER TO 2
GO TOP
CLEAR
@0,(80-LEN(BMMC))/2 SAY BMMC
?
?
TMP1=0
LOCATE ALL FOR 部门编号=BMBH
DO WHILE .NOT. EOF()
   @ROW(),MOD(TMP1*20,80) SAY 工号+" "+姓名
   TMP1=TMP1+1
   IF MOD(TMP1*20,80)=0
      ?
   ENDIF
   CONTINUE
ENDDO
?
?"部门人员总数: ",TMP1
WAIT ""
CLEAR   
RETURN
PROCEDURE 新进
PUBLIC BMBH,XM,XB,GZ,GH
BMBH="   "
XM=SPACE(8)
XB="  "
GZ="  "
GH=SPACE(5)
SELECT 1
SET ORDER TO 1
GO TOP
DO WHILE .T.
   BMBH=对话框("新进部门编号(查询[?  ]):",BMBH,"","")
   IF BMBH="   "
      RETURN
   ENDIF
   IF BMBH="?  "
      DO 查询部门 WITH " ","   ",SPACE(10),BMBH
      LOOP
   ENDIF
   LOCATE ALL FOR 部门编号=BMBH
   IF .NOT. FOUND()
      TMP1=对话框("无此部门,请再输一遍."," ","","")
      BMBH="   "
      LOOP
   ENDIF
   EXIT
ENDDO
XM=对话框("姓名:",XM,"","")
IF XM=SPACE(8)
   RETURN
ENDIF 
XB=对话框("性别:",XB,"","GET1$'  男女'")
IF XB="  "
   RETURN
ENDIF
GZ=对话框("工种(工/职):",GZ,"","GET1$'  工职'")
IF GZ="  "
   RETURN
ENDIF
SELECT 3
SET ORDER TO 1
GO TOP
DO WHILE .T.
   GH=对话框("工号",GH,"","")
   IF GH=SPACE(5)
      RETURN
   ENDIF
   LOCATE ALL FOR 工号=GH
   IF FOUND()
      TMP1=对话框("工号重复,请再输一个."," ","","")
      GH=SPACE(5)
      LOOP
   ENDIF
   EXIT
ENDDO 
APPEND BLANK
REPLACE 部门编号 WITH BMBH,性别 WITH XB,姓名 WITH XM;
        工种 WITH GZ,工号 WITH GH
SET FORMAT TO C:\RSGL\RSGLFMT\RYJL.FMT
EDIT RECORD(RECNO())
SET FORMAT TO
CLEAR
RETURN
PROCEDURE 离职
PUBLIC GH,BMBH
SELECT 3
SET ORDER TO 1
GO TOP
DO WHILE .T.
   GH=对话框("离职人员工号:",SPACE(5),"","")
   IF GH=SPACE(5)
      EXIT
   ENDIF
   LOCATE ALL FOR 工号=GH
   IF .NOT. FOUND()
      TMP1=对话框("工号不符,请再输一遍."," ","","")
      GH=SPACE(5)
      LOOP
   ENDIF
   BMBH=部门编号
   TMP1=对话框("确定要离职吗(Y/N)?","N","@! Y","")
   IF TMP1="N"
      GH=SPACE(5)
      EXIT
   ENDIF
   EXIT
ENDDO
RETURN
PROCEDURE 调动
PUBLIC GH,BMBHOUT,BMBHIN
GH=SPACE(5)
BMBHOUT="   "
BMBHIN ="   "
SELECT 3
SET ORDER TO 1
GO TOP
DO WHILE .T.
   GH=对话框("调动人员工号:",GH,"","")
   IF GH=SPACE(5)
      RETURN
   ENDIF
   LOCATE ALL FOR 工号=GH
   IF .NOT. FOUND()
      TMP1=对话框("工号不符,请再输一遍."," ","","")
      GH=SPACE(5)
      LOOP
   ENDIF
   EXIT
ENDDO
BMBHOUT=部门编号
DO WHILE .T.
   BMBHIN=对话框("调入部门编号(查询[?  ]):",BMBHIN,"","")
   IF BMBHIN="   "
      RETURN
   ENDIF
   IF BMBHIN="?  "
      DO 查询部门 WITH " ","   ",SPACE(10),BMBHIN
      LOOP
   ENDIF
   SELECT 1
   SET ORDER TO 1
   GO TOP
   LOCATE ALL FOR 部门编号=BMBHIN
   IF .NOT. FOUND()
      TMP1=对话框("调入部门不存在,请再输一遍."," ","","")
      BMBHIN="   "
      LOOP
   ENDIF
   EXIT
ENDDO
TMP1=对话框("确定要调动吗(Y/N)?","N","@! Y","")
IF TMP1="N"
   GH=SPACE(5)
   BMBHIN="   "
ENDIF
SELECT 3
RETURN
PROCEDURE 查询7 &&部门编制之查询
BMJB=" "
LSBH="   "
BMMC=SPACE(10)
BMBH="   "
SELECT 1
SET ORDER TO 1
GO TOP
DO WHILE .T.
   BMBH=对话框("查询部门编号(查询[?  ]):",BMBH,"","")
   IF BMBH="?  "
      DO 查询部门 WITH BMJB,LSBH,BMMC,BMBH
      LOOP
   ENDIF
   IF BMBH="   "
      EXIT
   ENDIF
   LOCATE ALL FOR 部门编号=BMBH
   IF .NOT. FOUND()
      TMP1=对话框("无此部门,请再输一遍."," ","","")
      BMBH="   "
      LOOP
   ENDIF
   TMP1=对话框("部门级别: "+BMJB+" 隶属编号: "+LSBH+;
              " 部门名称: "+BMMC+" 部门编号: "+BMBH," ","","")
   BMBH="   "
ENDDO
RETURN
PROCEDURE 增加
PUBLIC BMJB,LSBH,BMMC,BMBH
BMJB=" "
LSBH="   "
BMMC=SPACE(10)
BMBH="   "
BMJB=对话框("增加部门级别(A~Z):",BMJB,"@A !","")
IF BMJB=" "
   RETURN
ENDIF
SELECT 1
SET ORDER TO 1
GO TOP
DO WHILE .T.
   LSBH=对话框("隶属编号(公司[000],查询[?  ]):",LSBH,"","")
   IF LSBH="000"
      EXIT
   ENDIF
   IF LSBH="   "
      RETURN
   ENDIF
   IF LSBH="?  "
      DO 查询部门 WITH " ","   ",SPACE(10),LSBH
      LOOP
   ENDIF
   LOCATE ALL FOR 部门编号=LSBH
   IF .NOT. FOUND()
      TMP1=对话框("隶属部门不存在,请再输一遍."," ","","")
      LSBH="   "
      LOOP
   ENDIF
   EXIT
ENDDO
BMMC=对话框("部门名称:",BMMC,"","")
IF BMMC=SPACE(10)
   RETURN
ENDIF
DO WHILE .T.
   BMBH=对话框("部门编号:",BMBH,"","")
   LOCATE ALL FOR 部门编号=BMBH
   IF FOUND()
      TMP1=对话框("部门编号重复,请再输一遍."," ","","")
      BMBH="   "
      LOOP
   ENDIF
   EXIT
ENDDO
RETURN
PROCEDURE 取消
PUBLIC BMBH
BMBH="   "
SELECT 1
SET ORDER TO 1
GO TOP
DO WHILE .T.
   BMBH=对话框("取消部门编号(查询[?  ]):",BMBH,"","")
   IF BMBH="   "
      RETURN
   ENDIF
   IF BMBH="?  "
      DO 查询部门 WITH " ","   ",SPACE(10),BMBH
      LOOP
   ENDIF
   LOCATE ALL FOR 部门编号=BMBH
   IF .NOT. FOUND()
      TMP1=对话框("取消部门不存在,请再输一遍."," ","","")
      BMBH="   "
      LOOP
   ENDIF
   TMP1=对话框("确定要取消吗(Y/N)?","N","@Y !","")
   IF TMP1="N"
      BMBH="   "
   ENDIF
   EXIT
ENDDO
RETURN
PROCEDURE 查询修改
PARAMETER CXXG
SELECT 3
SET ORDER TO 1
DO WHILE .T.
   DO WHILE .T.
      XM=对话框("查询姓名:",SPACE(8),"","")
      IF XM=SPACE(8)
         RETURN
      ENDIF
      GO TOP
      COUNT ALL FOR 姓名=RTRIM(XM) TO XMCOUNT
      IF XMCOUNT=0
         TMP1=对话框("查无此人,请再输一个."," ","","")
         XM=SPACE(8)
         LOOP
      ENDIF
      EXIT
   ENDDO
   GO TOP
   TMP1=1
   LOCATE ALL FOR 姓名=RTRIM(XM)
   DIMENSION GHCHO(XMCOUNT)
   DO WHILE .NOT. EOF()
      GHCHO(TMP1)=工号
      TMP1=TMP1+1
      CONTINUE
   ENDDO
   MGHCHO=1
   DO WHILE .T.
      SET COLOR TO G+/BG,N/W,BG
      @7,(80-9)/2 MENU GHCHO,XMCOUNT,IIF(XMCOUNT>=7,7,XMCOUNT) TITLE "工 号"
      READ MENU TO MGHCHO
      SET COLOR TO G+/B+,N/W,BG
      IF MGHCHO=0
         EXIT
      ENDIF
      GO TOP
      LOCATE ALL FOR 工号=GHCHO(MGHCHO)
      SAVE SCREEN TO TMP1
      CLEAR
      DO &CXXG
      CLEAR
      RESTORE SCREEN FROM TMP1
   ENDDO
   RELEASE GHCHO
ENDDO
RETURN
PROCEDURE 查询部门
PARAMETERS BMJB,LSBH,BMMC,BMBH
PRIVATE BMJB,LSBH,BMMC,BMBH
SELBEF2=LTRIM(STR(SELECT()))
SELECT 2
USE C:\RSGL\RSGLDBF\BMJB.DBF
IF RECCOUNT()=0
   BMJB=" "
   LSBH="   "
   BMMC=SPACE(10)
   BMBH="   "
   TMP1=对话框("无部门!"," ","","")
   SELECT SELBEF
   RETURN
ENDIF
DIMENSION JBCHO(RECCOUNT())
TMP1=1
DO WHILE .NOT. EOF()
   JBCHO(TMP1)=部门级别+" 级部门"
   SKIP
   TMP1=TMP1+1
ENDDO
MJBCHO=1
DO WHILE .T.
   SELECT 2
   GO TOP
   *USE C:\RSGL\RSGLDBF\BMJB.DBF
   SET COLOR TO G+/BG,N/W,BG
   @7,(80-12)/2 MENU JBCHO,RECCOUNT(),IIF(RECCOUNT()>=7,7,RECCOUNT());
                TITLE "部门级别"
   READ MENU TO MJBCHO
   SET COLOR TO G+/B+,N/W,BG
   IF MJBCHO=0
      BMJB=" "
      LSBH="   "
      BMMC=SPACE(10)
      BMBH="   " 
      EXIT
   ENDIF
   SELECT 1
   SET ORDER TO 1
   GO TOP
   COUNT ALL FOR 部门级别=LEFT(JBCHO(MJBCHO),1) TO TMP3
   DIMENSION BHCHO(TMP3)
   TMP4=1
   LOCATE ALL FOR 部门级别=LEFT(JBCHO(MJBCHO),1)
   DO WHILE .NOT. EOF()   
      BHCHO(TMP4)=部门名称
      CONTINUE
      TMP4=TMP4+1
   ENDDO
   MBHCHO=1
   SET COLOR TO G+/BG,N/W,BG
   @7,(80-14)/2 MENU BHCHO,TMP3,IIF(TMP3>=7,7,TMP3) TITLE "部门名称"
   READ MENU TO MBHCHO
   SET COLOR TO G+/B+,N/W,BG
   IF MBHCHO=0
      RELEASE BHCHO
      LOOP
   ELSE 
      LOCATE ALL FOR 部门级别=LEFT(JBCHO(MJBCHO),1) .AND.;
                     部门名称=BHCHO(MBHCHO)
      BMJB=部门级别
      LSBH=隶属编号
      BMMC=部门名称
      BMBH=部门编号
      EXIT
   ENDIF
ENDDO
SELECT 2
USE
SELECT &SELBEF2
RETURN
PROCEDURE 对话框
PARAMETERS SAY1,GET1,PIC1,VAL1
PRIVATE TMP1
VALID1=IIF(VAL1=="","","VALID")
TMP1=(80-LEN(SAY1+GET1))/2
SET COLOR TO G+/N,N/W,BG
@10,TMP1 CLEAR TO 12,80-TMP1+3 
SET COLOR TO R/G,N/W,BG
@9,TMP1-1 TO 11,80-TMP1+1
SET COLOR TO GR+/RB,N/W,BG
@10,TMP1 SAY SAY1 GET GET1 PICTURE PIC1 &VALID1 &VAL1
READ
SET COLOR TO G+/B+,N/W,BG
@9,TMP1-1 CLEAR TO 12,80-TMP1+3 
RETURN GET1
