Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796965800;
	b=tmvvor1DwuJZytfEyiRhgGm3aZbqUzLGYy4m5Sh1P690A3aTKebCYXyyVVVgbK+vhNTj
	 aSV/4dzviTU2mT1lG8hUkTHHTHLHcHB9F4b0r+pec4mbq1SAbywRallabUIJR8N9jWoj6
	 n7KI4fHn0PedENyEVzvOz0Q4AvdDgGsKB6yTvD8N3qaE8h5yrWWnGN3Og34zwlj3Z+MmC
	 lc0h5KfCRn/viQNpDCbihK/lcJ2DM9sGfJ7Pm8bC8DKE4GYF+CqcSFibiKryjJEXEW3qk
	 N6lhZj5ex2HCEjbMZaSMlEKhSwjXuW7Y5HxC3J9TiYri94FDy3oSS3bPm0vpv0ZdeSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796965800;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zF4BTPGtDwtlAjjywWWgnfvzrJ19Puk9r1nt42nssjg=;
	b=lGNQHJC3swbFGlRCdooRSQpD/lBAi1nv8aJop+TR8Mf9G4uWRByIrcl40lq49sGb7ooL
	 Zg9jFisumnZLQQtbYP/Vujh0fVbz0eDBELifmMqkR2LQNGq722vAcpzUciv5WTv9xVPce
	 3DYTkc0L1kauH0VrpSZDt+adXcgPUFCgeOZeXh79MH6ngSF2BMZuZKO4zQV/E0k60TMsK
	 AA8anADT4UgJL50+kFuznYkVELxuD2g8qF0RI699kLse7CorNGQT2IxBOloOYp0JnonTF
	 /msrf7p2PoTT09o9w4Tadu2arAwg1nhcIZwG/b5xl29Uenww9qXeihl8DWT48JVNW6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dS5FotT6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XTE48lFL;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A91CE606A31D
	for <linux-remoteproc@vger.kernel.org>; Fri, 11 Dec 2026 05:09:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A91CE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dS5FotT6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XTE48lFL
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB4uV872576700
	for <linux-remoteproc@vger.kernel.org>; Fri, 11 Dec 2026 05:09:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=zF4BTPGtDwtlAjjywWWgnfvzrJ19Puk9r1n
	t42nssjg=; b=dS5FotT6m9yo9WN15oMJXeP3lB3feGDpaNupKpule1l+edpFjLy
	DQ26MFHU4VeY0mKwPAEs+Ru7XNge1v9jDZC5NudjtvEMUqiXyP4/CRdliYq3nQho
	+8Z5xIzUl26OBy2sGRsvrBhgcaVrORIOv63F0Zzbz7KZIbODgzZFs1tzAdrtS9ux
	ggB0Kkfdc59MSwXVkXgayEbfQYsUMI5KOPlSNcBlxncsZkZKg3Wx6YRwnNvvzXQ6
	gBrtUguUB9UUC7cOBLhqIWTOXCwmtlmib2pjBOLVtduX4q0h86JAAuqrEDchzOtl
	d1CSTxUKENMQ2iRexLe7Wmj0BC3gC2RJHtw==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3hthef4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Fri, 11 Dec 2026 05:09:58 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b42ebf632cso198958a91.2
        for <linux-remoteproc@vger.kernel.org>; Thu, 10 Dec 2026 21:09:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796965798; x=1797570598; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zF4BTPGtDwtlAjjywWWgnfvzrJ19Puk9r1nt42nssjg=;
        b=XTE48lFLlv+ZKzl6TdKlAyjvoKVwvdg6UCMHCjU9NKJ+CYvc/mkQwCRsoKKMCcDvht
         /P21jN+tI6i83jKX5aEiP+pKmSyu0dTYS8x8dDbBtn3dx96QQhQ4OMX012Xw9SgA5dsD
         I+EIAw9DCD8a6+GsnZUV2xE2W01BzpcFLDrobgrubEXM+KE5mJRnPQubdZA4EgRN43/k
         5NOvqSL0vNkgya80ED+z0bM/h+f78o/Z+Bb3/d1KpqJ5eMimGrXhAuo/d+HRVqaCSrMT
         jaWaEzyuCRAVXGxgH+T7eLT0R8loIXMqpNJJ3aYOQxuQaouVmGIUoEdFggYFKMtgb+lc
         mQZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796965798; x=1797570598;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zF4BTPGtDwtlAjjywWWgnfvzrJ19Puk9r1nt42nssjg=;
        b=sEQuIFLpHLA37XGYLTSgBkUxGQ0PR2X8oM8tKr4O34C0K46oA6dV9pia5mB0h85ggx
         AEH1USHjkF89OYuz4HOIPFCfEZYaqrXaaqDlaKP67qaztwmKRwo5mERf6D5/MMJd2jtA
         fhCESVOrMBsjOXzOrEUNM7sxKUGma+RiSCjkGVNjQrQSeUeyz3LSXg140WP9REiUMTS2
         ZPGSfPbwq1coTq/XXujqTxDhv4omvMTuy4cQWu3oKS2C6AJxJDSs1AomvP7ac3l+1eBg
         imXnwEQIVVV0ypkTx2GCPYlqKk3Sb06Cr89Qwwnt+tCUZIpl18IlHC3KbdiECzmrKl+i
         LzPw==
X-Forwarded-Encrypted: i=1; AL+hErEAgPnD65RPycYHA3dKghs96KFGYc+9sY/cbEy2jvTXj0ykDvs9apJZq87by2H675mho72IB4QupRoTbNocMo7M@vger.kernel.org
X-Gm-Message-State: AB4q+uGOG53AtUUFe5iqL++j3k+rAF6rEww+W1ErkwLK84WgPWakll7/
	nzQtenOkROx6kttAozCHpK4Ybir0qJIw9UqTKvfrPTRWlCYvoLPEajWKbLj8o5XOFhRD44kHOX4
	ma+kEzeW1C1s43TwlcTgKccyEA2KVYB8ZfJvpeUuN74uY45uELpjaYLwJNsWIm5C1dgHGlvtv
X-Gm-Gg: AZFdTZeFt2ibRhnkLSLJ8zlxe/d7LDJUlmXz4v0wQ4zHwjCLWqxEYqrzV8snG486vEa
	9zhPs0Z/5aZ1t5H5EnJ8nrVndHHQqYhlo5d9qTY29kSOwfAgoQuwpaVpOU1OCjZqcwqoCHTH7eL
	UAJmMaQojcmOUia5TNI4q4Uc1bfDOk+SQzQb+pN8BnI1/94n4rcsR3x+zRMXrXOMQvgimBLYn8G
	W3VEv5nx4bxzyS8UEag4EiuFC9bThDngbshxAgsQmjUHF0gmDWkwjMaP2ahnzykPw6hwKs7Rtqj
	c8mH5q9RP97oopv21K9AOR0dXldA7L4dT5RBymElxjNyKPsgkiINbVKolCcl1I1oz2jkCe/E2zf
	dSPR8v5C8zQpSo5Kp1l8JPMOcgAgwEJnmXCA4zl2iZPoaMbvK3G9E1WVYD0hrstaoF18FVqHtQh
	/KuWYXFMNUP5sToUeJx0goPe15KvFlDHJ++RIU+A==
X-Received: by 2002:a17:90b:548c:b0:3b5:35eb:5ea2 with SMTP id 98e67ed59e1d1-3b8ba01d7d0mr1045004a91.0.1796965797259;
        Thu, 10 Dec 2026 21:09:57 -0800 (PST)
X-Received: by 2002:a17:90b:548c:b0:3b5:35eb:5ea2 with SMTP id 98e67ed59e1d1-3b8ba01d7d0mr1044984a91.0.1796965796766;
        Thu, 10 Dec 2026 21:09:56 -0800 (PST)
Received: from hu-ggarmidi-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf0c5c0bsm1403148a91.16.2026.12.10.21.09.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 21:09:56 -0800 (PST)
From: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
To: andersson@kernel.org, mathieu.poirier@linaro.org,
        konrad.dybcio@oss.qualcomm.com, dmitry.baryshkov@oss.qualcomm.com
Cc: quic_akdwived@quicinc.com, sibi.sankar@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
Subject: [PATCH] remoteproc: qcom_q6v5_mss: Don't disable a regulator that failed to enable
Date: Thu, 10 Dec 2026 21:09:49 -0800
Message-Id: <20261211050949.4071861-1-gopikrishna.garmidi@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAyMCBTYWx0ZWRfX2TaXk/hSrraE
 RzQx2zngU66uA0NOFw1LyYYhi6KHsGlhF7TA4ZDOW0Oy4m8Ebzj9Wy3ylYimqh3vct+WhvFpenb
 Ox1faauFTVn3GtOPez6OduwH5yKxzxpdQxcg22A4BzAQKzgENUNCmYdPRy1mSsBbNBXBpzAUM+c
 OqY6C/DiYLw4WR2dhY6r9DAqeIgbDjYjwr2jUVS5q5y88fI9sTxDhkaObnY77RsslUU1bqeDbRn
 zhl+O2gr4v7G2Id7q8UvWvZkSBt8eZ7lg8wfqPDMws0J7Hbqw1v3rc2J74Tmc5/omwBdzqHMj92
 7EqGrEzSLLkNgHDrImRFetYiDLFuMdOEIs25JFx+CupzV1jFFVTtkkp360iu8UQ+3kvmG1IUj/L
 rlAIR3kmUzWF2PTu2yLE27TkeXXFzTZFSBn+fjTVzin+WE49mPTg3DrNPsh6WclxPoaW/fFmnF7
 M27/Z1Sfl7CHK8eAumA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAyMCBTYWx0ZWRfX41Y02M2GauOL
 M0YrPd5K4JVkeJILZWQZIVnGqk7GP0U//73wy21gSKJoIjF4FV2rnFxKzNlZej+iZAWScCoAI8F
 94ZniwJsS9rk2tfyRfjpwkdJnMBXoxM=
X-Proofpoint-ORIG-GUID: psWy3LJhleACUwhf--DjencWS-ctRdud
X-Proofpoint-GUID: psWy3LJhleACUwhf--DjencWS-ctRdud
X-Authority-Analysis: v=2.4 cv=F+HC5ahN c=1 sm=1 tr=0 ts=6b1b85a6 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=_5xdx0ag6yqpGd1UeuoA:9 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 spamscore=0 impostorscore=0
 phishscore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110020

When q6v5_regulator_enable() fails at index i, the error path starts its
unwind at i and calls regulator_disable() on regs[i], which was never
enabled (the failure happened in set_voltage, set_load or enable
itself). This triggers an unbalanced disable warning and can drop a
reference that another consumer of the supply holds.

Start the unwind at the previous entry so only regulators that were
actually enabled are disabled.

Fixes: 19f902b53b47 ("remoteproc: qcom: Initialize and enable proxy and active regulators.")
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
---
changes in v2:
- Removed the comment
---
 drivers/remoteproc/qcom_q6v5_mss.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/remoteproc/qcom_q6v5_mss.c b/drivers/remoteproc/qcom_q6v5_mss.c
index dd052a62b858..265702911254 100644
--- a/drivers/remoteproc/qcom_q6v5_mss.c
+++ b/drivers/remoteproc/qcom_q6v5_mss.c
@@ -336,7 +336,7 @@ static int q6v5_regulator_enable(struct q6v5 *qproc,
 
 	return 0;
 err:
-	for (; i >= 0; i--) {
+	for (i--; i >= 0; i--) {
 		if (regs[i].uV > 0)
 			regulator_set_voltage(regs[i].reg, 0, INT_MAX);
 
-- 
2.34.1

