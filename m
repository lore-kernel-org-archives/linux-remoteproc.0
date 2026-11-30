Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032439;
	b=5kMrl/107j3yp1Ys6Hl3jWH7EdPR9hGmhw4qw8WxzaybOrKRD61pHL0Via/EnTXm8vQB
	 LMIggYPyXsp/bzzTewazCcAG77bVeXerBWjjZlV1SRrx21zKtkEjlmyDw79yt4ep9IUzh
	 VmhO3ErFz5xY+sUQlnMk204l4G2hKIiMiXjf/Kyi8iH5/2iAkrQ54ukQst7lbaVAGtekc
	 kILxB+/GP9Y79ifnklNeUSea3l03nNj8FapFjqQLDzxYwQ2v4J4zsvRkRXvj/699hidYH
	 vlom52ScVqtvbmw2VWimA4oMsWgW7bYSZsAYCOkJGKIWf/4IA5Z3EFf2I3g1RWeuCAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032439;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=W3egK2GV6CsR+q+sPbk+FQ5FOIQYnBySdm5tvOqapNA=;
	b=d9nCZL/Ck6RqEbt57WLnIUCiINc5ugo/W+EDzDpWPNyYFsUYW8uRClIhD+mRQBYNKtvr
	 8YIarur8GW19rKbbZzyXkab+02JHvgg6M7K5zxQqBqlSNcw2OuSSuEdXOeel9gJNhJCyO
	 BImB6r2aMyXgXfAmpPRwX0XU/EcpjUxtz3KZaR3EcY/K0VcVKpukgOYhqM3tKjRa1h8jJ
	 6t8nqRzEuT9Orfv7xCWC5kCbydbBhycRpflIw4EBTwaNAqozL4Fe8ChFOOuvYRMH22qN+
	 7bXblrtVK/giLz+ga/Ix08W6Lfm1UPBlqd3MI5/gtK1hoIiM+1ofBGV2iHmaQuprICA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lhd2B9bZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HVLiRekI;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 779BC606A325
	for <linux-remoteproc@vger.kernel.org>; Mon, 30 Nov 2026 09:53:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 779BC606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lhd2B9bZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HVLiRekI
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9Ursn2612611
	for <linux-remoteproc@vger.kernel.org>; Mon, 30 Nov 2026 09:53:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=W3egK2GV6CsR+q+sPbk+FQ5FOIQYnBySdm5
	tvOqapNA=; b=lhd2B9bZbSuno/YQXg349bQh4WRWmGq4TYnMv9PsBINbdLfWHGr
	oklZy2fmlu/sigUHCiRfZkdUg25cui3asM01jdSegT0IPDkSEvx1jtgmgTYgaT8a
	loS3hHEeAUfOIc+z3brg/9YUF0ylWRwZs/TWYYOEFZwNnzn+YZ5VR1MNWRTMYbnP
	/mIIkBJO7VcL6UI91X2dCn5Z7DUs8HjdNNyDTe/pSpIz5xcCnZIG8695oQdYeWOT
	ecI3P6Xl6U2kxjCekMtHlXvWiT18KR3H/nSltAl2ToBjrQ07uBLbNZ4lUwtEOkTc
	ff6xRwM3HqS0wJDYoMGsKbva1QeNsW9jHUA==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j92qus33j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Mon, 30 Nov 2026 09:53:58 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386c3309469so7428445eec.0
        for <linux-remoteproc@vger.kernel.org>; Mon, 30 Nov 2026 01:53:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796032438; x=1796637238; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=W3egK2GV6CsR+q+sPbk+FQ5FOIQYnBySdm5tvOqapNA=;
        b=HVLiRekI+UXuDdVnQWk0IITOIgyaY/jcrCxZXWLDjN/M9TQPn1zVf8f0cHUOE5x6pc
         lMJzw2Y+k3BQoERl6DOeke1z5FqlaODarYLke/5gyNaNIZZdIIf8g2uCO/rQLvUoaeEC
         uN9oKeikYXq69/35tgkGe5CwLtcG6OqqVaMHuYqtUQHYJSsFBEfdRsN/HnDtMJWuc+dW
         zRMyjTPt/y8vFICCPmSdjgaQHXR5x3eEdP6I8i5s8VrccZvDEwI0hr7Cw7WYcCZHIrE3
         0QeuKotD1o+A3HZBfGbDdO+Bjh657tO5QEYfAsudXiG6OOXGdh3xxGsaoo9uLJWgo/WS
         s9yA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032438; x=1796637238;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W3egK2GV6CsR+q+sPbk+FQ5FOIQYnBySdm5tvOqapNA=;
        b=clQJgh7OF7nrdg4YYJv0iQ2+CrEkSwiw4aOmKswY47Ni8rLNJD7+lH8Qd+v7sC2O4c
         nujgAIuE82brjF3j5CH4mVqZNRDCJjEv2+g7pB7C9ZIimH8JCOYh+s29kxr86pfP/Fp2
         oPR/68M7s2TrjHhgtffyfb/9xcBzwhXnZdYNP0gna5wnmJAdWriGlVu9fAt/meg6RdG+
         TqP5QAeqFlTw9OGiDr5Q6baFzN3v054wgz5KaEEJ7M2xGnNOS/PChWTllCCMIpMXZ3js
         yxXn3UAO0X6hyaZgnmDwWWiDdBppv1uK6lCuIzL/BHJrpAeoe71jFl1B22f+pQmaUFvJ
         msEA==
X-Forwarded-Encrypted: i=1; AL+hErGxAKhrDJjLxYClW2vWVvhOyEDj4sYUmU4f6g3ojzkGULmTJE+KzLpjJfEiwDZnyj12+J+siIV11jEdC4fBYf9Q@vger.kernel.org
X-Gm-Message-State: APuU4Z99nZb70ZJ2rzx4rysalxuOq615BwtiUdM+MHBTCng0s6pPS+yL
	YI9r1t9D2Iwb85iyXiYd5lh1ztNIxMaLBKLcSFdNtTFSf+60S98N1OWZW3eXFMvYexrDTWBWm9r
	k3d+B4RUNBYTyAK/aSwNSOZ2tXib3WLeVD4yoAmuuHC6sRRM2QEUxIrijygd3YnI2BumKuSk1z9
	ETe/f/Pww=
X-Gm-Gg: AZFdTZehChUd6IMsybQCGtqxF51Xj1MtAlHGEr8K4CtqmeN2PqS4I00koYwh6Jx1Hnw
	qiTfq49Oe3vc7nAObZIcYy9vD2ZpdpnzS4KatdtMdCD1y1zOW/+VUcBODXp8yBpe8IMrFdf1KpI
	URKqigrZ6TprZlChaDL7BaD3rWjP9NB3kPuwUJ4JNQbC5hyyEvuYWFHoHfm31ZqqYDKJvpwDtDQ
	a9wfmyUhYHaOL+1Sh71Ej7HxI92kUYgQZZfoZtJ/HtyrQMiTt1Y6TpSa4inOp5mNUquy8AQS+54
	zVdc1buF72MDv9faP32I5Ah8Ham8OjnU1pGZbhWj1bWrkpnwg7WY81pOBar+6OQ3MCiYxlu+BG9
	xBp3sa5QRWIVu+HYaopAVx6QQWpKb8kFDvXi8oi8g29gpSpK343oDRB3sCDms4Z5fF5E8/mgQkN
	v6Q7Zuva9oOG+6VXGGIfaL1Ppn7piSugsZPZigIg==
X-Received: by 2002:a05:7022:290:b0:1b5:25e:958d with SMTP id a92af1059eb24-1b5567bb581mr30628407c88.5.1796032437949;
        Mon, 30 Nov 2026 01:53:57 -0800 (PST)
X-Received: by 2002:a05:7022:290:b0:1b5:25e:958d with SMTP id a92af1059eb24-1b5567bb581mr30628384c88.5.1796032437519;
        Mon, 30 Nov 2026 01:53:57 -0800 (PST)
Received: from hu-ggarmidi-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5569bffd2sm71752137c88.0.2026.11.30.01.53.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 01:53:57 -0800 (PST)
From: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
To: andersson@kernel.org, mathieu.poirier@linaro.org,
        konrad.dybcio@oss.qualcomm.com, dmitry.baryshkov@oss.qualcomm.com
Cc: elder@kernel.org, sidgup@codeaurora.org, rishabhb@codeaurora.org,
        sibi.sankar@oss.qualcomm.com, linux-arm-msm@vger.kernel.org,
        linux-remoteproc@vger.kernel.org,
        Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
Subject: [PATCH] remoteproc: qcom: ssr: Check kstrdup_const() result in qcom_ssr_get_subsys()
Date: Mon, 30 Nov 2026 01:53:54 -0800
Message-Id: <20261130095354.671481-1-gopikrishna.garmidi@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: G4dI3aOrHurVxvjH8dFQcfm1_tUNmttN
X-Authority-Analysis: v=2.4 cv=C4d8WgP+ c=1 sm=1 tr=0 ts=6b0d47b6 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=pnWX2HopPRZ6bC8kK5EA:9 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfX5KuXMAQ3BtW1
 QOrc3BaqLlM5hytQcqLwk97POgFjFk2AtKuDVRLddss7mULT6fx/p9nBv8JVHURfxv/8B67lQLF
 fbj/Ybbp5He85sTbdNkrEaSBGsAEN62sKh0gFCv7Db3Gt5aWoxxoaryEkIv1HjOpOB/Z41q2D+G
 F1myCX5FM2b2xxSk8ibAZ9L2Rr6qqNkAc/JJcVW5Vl23ENL5H53x54YDVMk/y8/9IwVzVRU/FTn
 6jrRUgxtyruFpnhkJl8tQKTN3IgqXTDNQvnn8PQgH9hAMhPwA//JhYH+DDke1ooYrLhCKL6WS5y
 ojH8OXm+nq/jSlxtkZHEkxPvnLatTnO8zs/careH4RDZ2X+ZOVNGicexLjfeRPHPUjpARbVi+iL
 9HjRb652fq7vOhT9mIdzAyzpunoYd9x8Fg4GgeJ4s08C5iJtR3w3HFuB1zUQbPALYHjYkLyrVBq
 /6e7TmFtMQAq/AVj3TQ==
X-Proofpoint-ORIG-GUID: G4dI3aOrHurVxvjH8dFQcfm1_tUNmttN
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfX+OngUwZi4dMh
 GlHgF415qG0ni+4PtxsDdsaJUh/vHoDt/Wkq0quTSfkHvYhLBM37+qn2Ak4eku9ZKom9JaVrjuJ
 9sVR6+EeUKW5vo79MrOAxPw301hfKUM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 spamscore=0 suspectscore=0 clxscore=1015 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300039

qcom_ssr_get_subsys() stores the result of kstrdup_const() in info->name
without checking it. On allocation failure the new subsystem is still
added to the global list with a NULL name, and the next lookup does
strcmp(info->name, name) on it and crashes.

Free the entry and return -ENOMEM when the name can't be duplicated.

Fixes: 5abfe5cf0b83 ("remoteproc: qcom: Add per subsystem SSR notification")
Signed-off-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
---
 drivers/remoteproc/qcom_common.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/remoteproc/qcom_common.c b/drivers/remoteproc/qcom_common.c
index 5294e327f158..2bea0c3a61a7 100644
--- a/drivers/remoteproc/qcom_common.c
+++ b/drivers/remoteproc/qcom_common.c
@@ -395,6 +395,11 @@ static struct qcom_ssr_subsystem *qcom_ssr_get_subsys(const char *name)
 		goto out;
 	}
 	info->name = kstrdup_const(name, GFP_KERNEL);
+	if (!info->name) {
+		kfree(info);
+		info = ERR_PTR(-ENOMEM);
+		goto out;
+	}
 	srcu_init_notifier_head(&info->notifier_list);
 
 	/* Add to global notification list */
-- 
2.34.1

