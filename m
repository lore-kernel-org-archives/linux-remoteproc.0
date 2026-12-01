Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796108529;
	b=28JnObdwyFLOkQzXTMjSAj9l3ayv1nb03vSmWoMa2Nj6ENw8zKH8aY12Vr6vveFFs7cZ
	 VbLtm8n3w41DAUo/gjcOOa4/Bn22J7z7a3VmDHWNNBxtwSO8//46Ol3L3fmcaZamfpOa+
	 weR8WC/RXC7i5/v/OHipjVwsCLN+q29hepsYxbzfsgHGX4XQo5P3fg8c3N0xGq25HfgPc
	 OH52Or2YqXOgfppolKN/CMXKFkX6oyVvm+j1eadBtvCq19L7p29mbvPTUgGU/UzuQGJgY
	 JWA3/5boTQPahZGUZvQ1XOyvSFlT/FFIGxwuw2w/Zi45Ap9OyjJyQEqdgN/6mmLgH1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796108529;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=E5Dq0m8vUJjsEAfqs3bdZQAq+HtSD1tqhYPT6kAEwZc=;
	b=MWLn9h+u7bu6jHC8stDFeJcMpEIcmBmZiSMZsXJgM6NXxyvEGuEwbiJ0DUSzMVPyfCzr
	 iKASxxnmaJysiZknV0AYvI8KfjvxFXvn993i/fhq63kPjeXUISoRFmY5wimVuTZyAD2zr
	 VOygt72oKM9X8XUpNcg6eTbeitydyRHHPy4sy9EjhdEmbYisDGh4diEgHjjq9iPI8yjyG
	 dukSb7alKVyG2Z/RnhgRjoIPrSOLaPtw8+cYDEf9RH28oryBtfiTJ5/HYQu57LVhTVymZ
	 FVpkfhFpp4vhlWfk24OEweqA+kr8tcvoy+adqP74tBcdDXcaUe88pXvRZdZunm1WjKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BiJDfrUj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="h7/1P48l";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C196C606A32F
	for <linux-remoteproc@vger.kernel.org>; Tue,  1 Dec 2026 07:02:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C196C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BiJDfrUj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h7/1P48l
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12L60i1043530
	for <linux-remoteproc@vger.kernel.org>; Tue, 1 Dec 2026 07:02:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=E5Dq0m8vUJj
	sEAfqs3bdZQAq+HtSD1tqhYPT6kAEwZc=; b=BiJDfrUjQOXsr6iuguZU0tr3fMq
	KaNI7qMpE7le4ogsdleN3P5M47oEJv5cMZ9zJyiIGyoFMWIxc9n5q7foDqS4T00/
	jbXKrygjW2LtJOVsN5FaqAsbbdHN8JYIIZ3E+GLT/4BwIoy7t9u6CVmyP87M4XOB
	PVBBfmG5RuV62JryOkDhVoxBsvuu6Kq0MOGaaFrF/9sWoLqVLYU7m6Lg1F3ZPpbv
	dk5zNx755S1SLSAccMRqYMJXMgz/zujpm4FeGUaVOpcVNSaBX2MW3VXnHExk1bkG
	p8czL/sURWzeFndJTS4rvWskiNEXsfcIWI/WbrERh488EjpUUy0UFX58b6A==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ke31axn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Tue, 01 Dec 2026 07:02:07 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f04053e460so98329575ad.2
        for <linux-remoteproc@vger.kernel.org>; Mon, 30 Nov 2026 23:02:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796108527; x=1796713327; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E5Dq0m8vUJjsEAfqs3bdZQAq+HtSD1tqhYPT6kAEwZc=;
        b=h7/1P48lqoVXsEhg/yvgyfriM4vUbSKYblT7M7EGNtgfxew3maWjuUw0f3syed90m3
         /VgFy7aWzA/sU6ogcjYOPuTyoygsj98bm/RmZJ1ngUH4aDsv4ryO51f8RgVq/32zfJlT
         gIAY1GdRfrd2kcxMMvZKyT0HoiWUgcFZ4g4MHVpIazNYjCC3TwcvGM/uzlrX2yWfOS+R
         pRp4MxALu3ltVTQwxubjml+10ByCl+WFGjytJoYxlua4DgcLeqP3r2tqwqF0MQDcIVDd
         wIYcTLUQX+dsYzGZLCDL9e/Dz3fqC9VYnefJiorls74WRstyBssL+M64X1U4rvaIVK2F
         32ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796108527; x=1796713327;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=E5Dq0m8vUJjsEAfqs3bdZQAq+HtSD1tqhYPT6kAEwZc=;
        b=WtzCkzjYXCA66c9rUY0j2eS8Z2bNX1k/f1sEo/di4FVENemJLVA7P0WTgZ2fDmArQf
         TXZWKyPhu4NCGoTOUgjzmi0dIYJdAZAElOuY2wKvOBNTGFMGzZ5a/k7AUZ9grOYKB8QQ
         3o4TagJEbp/QJmhopm1TOKpKIBQgplzyaVZBoT0+FeZO+DrpuGgfYJBEHuHQ9pvDvKdP
         iig42/CN8SoG2XMgHMxl69aiA5gV+kdmmEiWYcVL0EITHYi6enRrq8DX4wtAsuXlR7gd
         Z+EhhvP1mNwGhhSXconJL7SON7rleXg19Vmzp+zk8KDTuPMKxlmjg4FSblc65Pfdp5tK
         kUkQ==
X-Forwarded-Encrypted: i=1; AL+hErG7nZx42rMciLdQ+boB15iQhCE4HrwIQumlAd/zIkXeBlihfJQpCW+rczyMaewFp4g0fDff/pRbCC5L09Mvk9Ag@vger.kernel.org
X-Gm-Message-State: APuU4Z/ncTljaugkWo8QwtARj9QlkCeGjvnuEw5dyiQP5MkwvOF9jKO1
	cv2bZiG0BoVZN4zH27TlxDZcAXIyiv7kOEB5ZBsg1HENl2hIeGU4arXmIio0npFG6VORb0VEEy+
	jxIRKayxsN/S74Qgq4LHf3UJV8Qtl1fL8aGcX0v6ha+DNwCKojTauvHQZGR2yV6QQxRspw+Nj
X-Gm-Gg: AZFdTZerIqIWLpjBnnHUCK8KGkQiqovwbiQAbR7qXd9T/7f5RLsO+DkNe9JzlyJMnq/
	bJ1IePm+KDAXH/hOPXCLAeRcHkXZWCu1C5u08WQ4DWzV6NVW9jGkF2X0DM3zhGK9kKWztSU30D6
	tyZgXwnuc9QaweOee6lEbbrvY3sbQQN7HFK/sjIUZTo844fSSwY7nmMAXq83HHDv+3TTg4DLQGi
	EGntXWywmDgeHJgGTeKzUHlQPKqWa17RyCf7+iX3CydnQ2V9cfS5Y7zj3Gngv8D8XT8/yvoRowz
	uA0hrQz8kbZBZGklNC3fEDlt/pL+5XSXR2sqAREBNZ+OczU/zYUTDeX7y4cidQajWF+YzJMAQxF
	sbp7bFgCw6Vxn9Ed4AJR/8PiyOOvHuRyCheHdvJO8VPkfwN7Pr2LrtZvFk/tCfkEnSHKgSK1BKt
	r3UuXnw3vqebqe8hprhDx+c+JOW+4RPH1u
X-Received: by 2002:a17:902:eccf:b0:2f0:25ea:8fa8 with SMTP id d9443c01a7336-2f03f176abamr392535355ad.19.1796108526518;
        Mon, 30 Nov 2026 23:02:06 -0800 (PST)
X-Received: by 2002:a17:902:eccf:b0:2f0:25ea:8fa8 with SMTP id d9443c01a7336-2f03f176abamr392534945ad.19.1796108526040;
        Mon, 30 Nov 2026 23:02:06 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f08d73dfe0sm141371245ad.69.2026.11.30.23.02.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 23:02:05 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Anandu Krishnan E <anandu.e@oss.qualcomm.com>,
        Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH v2 1/8] dt-bindings: remoteproc: qcom,nord-pas: Add ADSP1/2 compatibles
Date: Tue,  1 Dec 2026 15:01:30 +0800
Message-ID: <20261201070137.360878-2-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201070137.360878-1-shengchao.guo@oss.qualcomm.com>
References: <20261201070137.360878-1-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: -40W8FXtPuJzdxKV7T_G_JcV0PeTyF8c
X-Proofpoint-GUID: -40W8FXtPuJzdxKV7T_G_JcV0PeTyF8c
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyNyBTYWx0ZWRfX2Sz1o/su4MFy
 q4U6hEZUncLYhE9s+6QC5FRvyinggvHCYgWHOOTqn2yY+j7UhLZ9g5lJzq46v8OgP7TAL2Oi7dS
 5VcTIAs1Yl79PFi2HHmAacDknNPQLI0VqYkUCgh/9+jfCFIpyn+cqmcJCH6XaTYE9dLecc0ItGy
 KoGOelH1j5xqjUQd15BiHNXRbz+nvxYRYn7rQE3IFbaxeD6gfnzjSu/1+GNsSXrFPKmZEp8bWBl
 ubgViHkS6U8HDUcoKzVMikQu83NntRfUD/zYhuTDWTH9ZqFjrRXuYy1F4OapWHtr9AAEwgymIdp
 4XTZBocak7NE4jA4EKS8eL82bPSUxE3kBD0txBphI/6Ijj2QI3R78SWE/RP/M5r6unnxDFWxof1
 nFN+U8Im3SqWJo3MzfeIHoUL5Hc8HpbedwAWi2AUJX48eAfrFXwo7oStKuWhmcMVCQ9DlVq0NBA
 3+MCKtJT67vGSFSwYqw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyNyBTYWx0ZWRfXzYOKpEcd1u+9
 clRKaVmH+g5fFG2VUx4+p1gFYPLVVWqJRAGFtRJ5cQ/11VjRBeze8sxiKZmnnUcL+uj0IPjTeut
 hQPy17xJRjqpGqHrKlr0rQwQqM3NApY=
X-Authority-Analysis: v=2.4 cv=H8BOUOYi c=1 sm=1 tr=0 ts=6b0e70ef cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=e4ycz99Eomn38hpfaZIA:9 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 priorityscore=1501
 bulkscore=0 adultscore=0 impostorscore=0 clxscore=1015 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010027

Nord's HPASS audio subsystem has three QDSP6 instances, ADSP0/1/2, each
with its own independent QDSP6SS block and its own Peripheral
Authentication Service image. Add the compatible strings for the two
that are not yet described.

The instances are not interchangeable: the shared HPASS resources
(CRM_COMMON clock/reset and the AG_NOC bridge) are owned by ADSP0, which
initializes them before ADSP1/ADSP2 can boot. That asymmetry is inherent
to each instance rather than to the board, so it is expressed by the
compatible alone and needs no additional property.

Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 .../devicetree/bindings/remoteproc/qcom,nord-pas.yaml         | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/remoteproc/qcom,nord-pas.yaml b/Documentation/devicetree/bindings/remoteproc/qcom,nord-pas.yaml
index e90d2953ba69..ca473e68a3ab 100644
--- a/Documentation/devicetree/bindings/remoteproc/qcom,nord-pas.yaml
+++ b/Documentation/devicetree/bindings/remoteproc/qcom,nord-pas.yaml
@@ -17,6 +17,8 @@ properties:
   compatible:
     enum:
       - qcom,nord-adsp-pas
+      - qcom,nord-adsp1-pas
+      - qcom,nord-adsp2-pas
       - qcom,nord-cdsp0-pas
       - qcom,nord-cdsp1-pas
       - qcom,nord-cdsp2-pas
@@ -101,6 +103,8 @@ allOf:
         compatible:
           enum:
             - qcom,nord-adsp-pas
+            - qcom,nord-adsp1-pas
+            - qcom,nord-adsp2-pas
     then:
       properties:
         power-domains:
-- 
2.43.0

