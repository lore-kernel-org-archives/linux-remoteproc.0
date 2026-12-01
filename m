Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796108538;
	b=TtAoO7UzhTdBivawMvaKDW669iH2jK2CYO+YWEs6W/zLAIzchTSOzLAeSHZanxL+FEt2
	 uiMYlvgK7xizutCR7rFVqv7iJ8Q73cBdIIrb/ZEbLk0NpMgTX0l10kKfGMyVcjn65C2Wc
	 Z34oUAE70l8TVqN0xy7FwuPkdcTANeSsyqOFyXdWjGPIhBNAMJ6Bpiv5YJlr/J4mTfH12
	 K1FQG2ZVDpbV29M/c5x8O0a11c2txspSM2qoDX+71Ix2RDfh878YX+t8CkX4KoNHhq+2x
	 vDIxyWRi/VNH0r8RxbH+5JNPxi/7q2qBuCS2WrE9WJaW0uk+vD3v+ZbZws8IK/pvGLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796108538;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Vp5HlGmvBTQ/bzwmlO49JMpTH1T5VaaOt1Nk/c2ChfY=;
	b=xNuxxCNxwyeV+JDiq5ioA1Rh0EfxAc58T6Ym0/QowWAOfewtE4w0gTQ9UBkv6E7H0A+s
	 qfbvgDGBCQfwy98Rg1sqq3/P9CU+bcZrTAkNrFOJOnsExemR8CBn4UeWXKjhf3OfiAdtw
	 zkaKip73nmuWmOWzEoWwJ58wV9Fku0wPcBQl4KEkeFPaLK8J9TaLyrCSKDk6yGjPRrRNQ
	 wIm+yvngXwaJsBiX/N4yhyJlWqNsLLZ+CUJjTFowJapJWOEE3Ybhytq5naBQDSBT37Cps
	 wpyQVndKhV5PsENSGK1mAHpwby1bdsX8EBtfadxLI2y6ZFByS2uW/negEriUrygJLBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JpdrVQLu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jQsvapMw;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66C8C606A329
	for <linux-remoteproc@vger.kernel.org>; Tue,  1 Dec 2026 07:02:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66C8C606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JpdrVQLu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jQsvapMw
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12Kt2K2580257
	for <linux-remoteproc@vger.kernel.org>; Tue, 1 Dec 2026 07:02:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=Vp5HlGmvBTQ
	/bzwmlO49JMpTH1T5VaaOt1Nk/c2ChfY=; b=JpdrVQLu3bonJMHs//5Lz2248v7
	MSjAjxFqOSsM/DVn/02IND6LgSslhWGzsNLhGAK0vRxZcGpxy89BEFvisfv+dzYA
	PrGyC4uxibO5Hoa2MoWa5ExIAFbyzTP88chVXpTdNGdChj+fgne9Cnt6H17mIX8S
	2PqlNxTyLycfaGftxJ34rXbMzM/y9O4ITH4YusrHDKfMKUYVBvb/1NCkQZwpZNza
	SGk9bNJK4YgOX8Pdj35Wnp76SsHOZSIF7g+OqYcsWQRFxbBspkGdB3rSbh7Ff9tN
	NyaGmgctP6cg6WvGC2I6wJTz6DNonjrTc6Gw97zqL99ObuZ+yHEtRM/ho3A==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9cd3k37t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Tue, 01 Dec 2026 07:02:16 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f08491d837so61927815ad.0
        for <linux-remoteproc@vger.kernel.org>; Mon, 30 Nov 2026 23:02:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796108535; x=1796713335; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Vp5HlGmvBTQ/bzwmlO49JMpTH1T5VaaOt1Nk/c2ChfY=;
        b=jQsvapMwK76jj3q76f0n3vSboIAnmBxiYlq3S/k10fcQmHc7PzypYipgv1M4Cfqc8J
         Tn1K69P+eOa3TZKNBew0/ybqUEGNMzkrlHfcy815vuXnIkcvdYFUE33FjVf49/S0Hw9c
         lLbPOjDWk/+/3DpJc5epAsjH7yecUE05F955it9nU/PHJQSbvZ3yD6UweNSLWN+kkzTc
         8t7037k/d18fvDn28AMPo2JVSwtHb7HSt+UoxKZE0z0cs82wUvVX/atraHMBCHnqxj6P
         4tc0tbthYb4rTexkz++X2BhHx2La+NNDmlgs+Z3xbHI+2X/zr6LiIf1oB1mqYU03yFKd
         5/2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796108535; x=1796713335;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Vp5HlGmvBTQ/bzwmlO49JMpTH1T5VaaOt1Nk/c2ChfY=;
        b=g72IQanCIVmPxqawLBbrWE400luv6qv1h2C+zRA0nbTK5nSWY97G0KuQHevbeT2RlQ
         SAlrK2DNhCxnn8EL1Q6AT4v2N1Z43lvyACRTUi+QeO4jAqHhKbaJfXwnL1Vsb+SsT4fv
         mTnc2jBnKOOuLnKQ55a/tO3BvnE02exw1m35PcLf7sJX2RU+QmSjKWZUXCVkSTkF3eiZ
         z7HWuoNqBr68Z2IvmNNFGsA084zfHSR5Fv95CHia7X1g6oK3mmxQ6RPGZ0Kvlbf4Txl/
         X5FFSJLwxuO5m2ZCbjzRTYXHJNK/SycjrwnHI7+2JM6B5U8Vf8pTzZvaJ3ymhpdhHV9O
         Qo3w==
X-Forwarded-Encrypted: i=1; AL+hErFsxr3JT5fUNrG1QsTbP/r0vTgcjrqLbcUWEJCSVtv1SvtaHs4vmXW4Uggz+18rW8ua3ZPVZ3CZrHAUYCXmFX3f@vger.kernel.org
X-Gm-Message-State: APuU4Z+VHY/fgzf+cMP+2lYH/RL6Jspb58SPYQc8uNo2beRpfbO1E3QR
	jdVm6AN97mnhbwjJI25ijV4zY3iR1TbBR6SnjwOlq7jHCXYaSZC6rsmymr1pbWFOBwMGwYH7CYf
	1vM/Ajfr8VooxyGnQzOR1H0H13Xsf5wF+M79xj91ybok5zRwvRA5i/uKEszvNTPt5RXiy2Ihh
X-Gm-Gg: AZFdTZdJ3u/uy+dfC6JHOULW0gIH46UOlvX884AjHShXPSJwDILnoe9RGvXGWITaaok
	YYPZdqHmWNT73bFezZ5Ioi++hPRjx0Jv6DWHHCrz951l3EfEonezjctLtTlzYK+Fa6gMbJov51v
	48VjfmcOjlO5sq+/+uY/ZHRUtVqJWxc2Nw9AW7VEQeGwIk7ytIXjqGFj5ZuBRD/+oc22Xpx+0tU
	Xn+vM617GuV8I9pqF5L25AQho6wsDO7BRRWOFG5t+3enXztKeJ5+Z9/85fVTlRvgcbhcMUmVg1Q
	D7Dr0Ym2q+T1NbxYsgxzqWXraq4PCywEUquQpWP0tB9jHzdClpQN+8RYxx15LC3Fq3ya1P3fcAa
	7Ngd5WHcBnqQKkVTLev6FpscTEWD3+lxlYHoUZrq7RHtgKxsJ+c+F0aCX7XHZjn1ECE6+9mb+Gh
	ZrO27SqrCWxoyqGp9krJ2pioiZV7T7jZpy
X-Received: by 2002:a17:903:3886:b0:2e9:723a:cf30 with SMTP id d9443c01a7336-2f03f0c190fmr351871285ad.2.1796108535148;
        Mon, 30 Nov 2026 23:02:15 -0800 (PST)
X-Received: by 2002:a17:903:3886:b0:2e9:723a:cf30 with SMTP id d9443c01a7336-2f03f0c190fmr351870805ad.2.1796108534491;
        Mon, 30 Nov 2026 23:02:14 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f08d73dfe0sm141371245ad.69.2026.11.30.23.02.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 23:02:14 -0800 (PST)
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
Subject: [PATCH v2 3/8] remoteproc: qcom: sysmon: Suppress notify between cluster siblings
Date: Tue,  1 Dec 2026 15:01:32 +0800
Message-ID: <20261201070137.360878-4-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: _NqBXo4QLhB2C_bd0Jg_NmyZ74s5_1hG
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyNyBTYWx0ZWRfX3CRw3EnHIfFP
 A3EavTQLskN+qnLN3wN6rKMfDr8F33i30wXcCHZGb/KDQGTsgAPZsjNpWpzOW8S0pZGnDWoME+2
 kzS/3D7WPosevkz2L7huWjwxTmlSZ14l6g5gK3m0sii5BIevu1NArxTxN7ch7WC4LymbPv+0FsA
 Zeuvjezk+WsXH6u6qvIf/aC5G9x3MjiweggdxpY4FsiYc0usg9C1zZjSlwhjcMlrFf4rFg3QwaI
 Bhgiyhk6MovLOvjBzLjC7OXJuzZQ5hWSBS9j+wVyB8U4HOds0dY5UYS7nAW6CcBHOI/GGiLdP8+
 7qiA74GEGxyS+267+Kp7VjPvHdcMs9zZXSCvuZZwC+GHeNbyDq3dUkqSY3uxZlC/jqT2yrX2hEc
 RNT0zPdIh0fdDFvp+v8Ki8/RDyununkjT4UnpLNjU6c15DKOp92NgYqkd2SmptYoVyT3SffP46R
 xmvKs2EQvf/9g9KV2bw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyNyBTYWx0ZWRfX73j12dgitDnb
 s7ZOfBr9hO1qQuKwlagd0Edrh/GgQzah2w+od0Zhc4pBRHHZi2pDBLV4fDtcx3nrZJVDRsK/JTW
 rIVqAuz+uMS9KbLpEWTT2VsTnBzqvUs=
X-Proofpoint-GUID: _NqBXo4QLhB2C_bd0Jg_NmyZ74s5_1hG
X-Authority-Analysis: v=2.4 cv=HIhWhYtv c=1 sm=1 tr=0 ts=6b0e70f8 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=46UpQkN11jhVck1dH3YA:9 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 priorityscore=1501 malwarescore=0 bulkscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1011 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010027

Firmware on clustered remote processors (e.g. Nord's HPASS ADSP0/1/2)
cannot handle the SSCTL peer-shutdown notification sysmon sends
whenever a sibling in the same cluster starts or stops, and the QMI
request instead times out.

Skip sysmon_notify() when the notifying and the notified instance share
the cluster identifier their owning rproc driver put in rproc->cluster.
The suppression is done on the receiving side, so that a cluster member
keeps notifying, and being notified by, remote processors outside its
cluster. Instances whose rproc has no cluster set are completely
unaffected.

sysmon_start() also bypasses the notifier chain: once an instance is up,
it walks sysmon_list and sends the newly started remote processor the
state of every other instance that is already running. Apply the same
check there, so that a member started after its siblings, as dependent
members always are, isn't told about them either.

Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 drivers/remoteproc/qcom_sysmon.c | 23 +++++++++++++++++++----
 1 file changed, 19 insertions(+), 4 deletions(-)

diff --git a/drivers/remoteproc/qcom_sysmon.c b/drivers/remoteproc/qcom_sysmon.c
index 61e1038328e8..fb6e741fe47c 100644
--- a/drivers/remoteproc/qcom_sysmon.c
+++ b/drivers/remoteproc/qcom_sysmon.c
@@ -67,6 +67,7 @@ static const char * const sysmon_state_string[] = {
 struct sysmon_event {
 	const char *subsys_name;
 	u32 ssr_event;
+	void *cluster;
 };
 
 static DEFINE_MUTEX(sysmon_lock);
@@ -473,7 +474,8 @@ static int sysmon_prepare(struct rproc_subdev *subdev)
 						  subdev);
 	struct sysmon_event event = {
 		.subsys_name = sysmon->name,
-		.ssr_event = SSCTL_SSR_EVENT_BEFORE_POWERUP
+		.ssr_event = SSCTL_SSR_EVENT_BEFORE_POWERUP,
+		.cluster = sysmon->rproc->cluster,
 	};
 
 	mutex_lock(&sysmon->state_lock);
@@ -500,7 +502,8 @@ static int sysmon_start(struct rproc_subdev *subdev)
 	struct qcom_sysmon *target;
 	struct sysmon_event event = {
 		.subsys_name = sysmon->name,
-		.ssr_event = SSCTL_SSR_EVENT_AFTER_POWERUP
+		.ssr_event = SSCTL_SSR_EVENT_AFTER_POWERUP,
+		.cluster = sysmon->rproc->cluster,
 	};
 
 	reinit_completion(&sysmon->ssctl_comp);
@@ -511,6 +514,11 @@ static int sysmon_start(struct rproc_subdev *subdev)
 
 	mutex_lock(&sysmon_lock);
 	list_for_each_entry(target, &sysmon_list, node) {
+		/* As in sysmon_notify(), don't tell cluster siblings about each other */
+		if (sysmon->rproc->cluster &&
+		    sysmon->rproc->cluster == target->rproc->cluster)
+			continue;
+
 		mutex_lock(&target->state_lock);
 		if (target == sysmon || target->state != SSCTL_SSR_EVENT_AFTER_POWERUP) {
 			mutex_unlock(&target->state_lock);
@@ -536,7 +544,8 @@ static void sysmon_stop(struct rproc_subdev *subdev, bool crashed)
 	struct qcom_sysmon *sysmon = container_of(subdev, struct qcom_sysmon, subdev);
 	struct sysmon_event event = {
 		.subsys_name = sysmon->name,
-		.ssr_event = SSCTL_SSR_EVENT_BEFORE_SHUTDOWN
+		.ssr_event = SSCTL_SSR_EVENT_BEFORE_SHUTDOWN,
+		.cluster = sysmon->rproc->cluster,
 	};
 
 	sysmon->shutdown_acked = false;
@@ -567,7 +576,8 @@ static void sysmon_unprepare(struct rproc_subdev *subdev)
 						  subdev);
 	struct sysmon_event event = {
 		.subsys_name = sysmon->name,
-		.ssr_event = SSCTL_SSR_EVENT_AFTER_SHUTDOWN
+		.ssr_event = SSCTL_SSR_EVENT_AFTER_SHUTDOWN,
+		.cluster = sysmon->rproc->cluster,
 	};
 
 	mutex_lock(&sysmon->state_lock);
@@ -588,6 +598,11 @@ static int sysmon_notify(struct notifier_block *nb, unsigned long event,
 	struct qcom_sysmon *sysmon = container_of(nb, struct qcom_sysmon, nb);
 	struct sysmon_event *sysmon_event = data;
 
+	/* Cluster siblings' firmware can't handle peer SSR notify; skip it */
+	if (sysmon->rproc->cluster &&
+	    sysmon->rproc->cluster == sysmon_event->cluster)
+		return NOTIFY_DONE;
+
 	/* Skip non-running rprocs and the originating instance */
 	if (sysmon->state != SSCTL_SSR_EVENT_AFTER_POWERUP ||
 	    !strcmp(sysmon_event->subsys_name, sysmon->name)) {
-- 
2.43.0

