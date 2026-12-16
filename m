Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797454439;
	b=n7+hyygVawAtTJWOBy51gaDT2AWYyOOlgvkKMWAqLkKBONobIYGG7s8KZGE6Gne5vNrn
	 oI1F996bZrvGReCLSbBlZAhU5dbQN0/4NCkoq4Zxy3CSk0HdSMFNvAp++21d411LPKpXb
	 uXkVfoCD9FcDhFCtBbRaFfsVpis2ZpCf8K977vjKKTM9zz4SEbXMtBJg3uO4/3fL1c8X7
	 f2vGGJd+9B6OCCQERfrF1rc6gAUdhMk52A0euF/sDt94d0Tv7NcX4H5gaC0hO0sk8qdN1
	 8OyQJnE19EPeQa6FzOz7LJsBp6zFR7whIF2OPm4b/yaQpg8brL1CPJdo+tTsSBMrsRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454439;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=pKFTsvw/RvhGYBZhlQkGxQiqbuD4xR24LKtrLeRPn/E=;
	b=xlS5pmDfDw98uhg3+EHjtS7EhFHZ3aloiK2Y3PAX0mhnaSWsDY7EdFg4pYZemBV8mCoC
	 bnqAc36L/Bhe9RGp7jq2b6W9MTwZ+hSg6TNyNbT92Aof06VM9IpeW1vC+XIq7AWekTVPH
	 9YmmecDrY13j6MHUeTd8VXqabT0fqVp99qErNpaQrDGdCfqhYNA00Tbm84E75xQo5WTFF
	 YJDSeeyegRRbTfpWp7dDWa0CcHMiyDg2IFO0yE7R9b9tJV7t8SNJd/Kf/Cwrm5mjTv3oG
	 9Nb55kzWs6jUD5zCM6IJ2njUqzVVDms0xvFj3olYHVq9gomcu40ZDWFaPSSBMH/rD0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Fc3UuMPi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="TCs/uTtv";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28291606A33E
	for <linux-remoteproc@vger.kernel.org>; Wed, 16 Dec 2026 20:53:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28291606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Fc3UuMPi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TCs/uTtv
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6tBS4080023
	for <linux-remoteproc@vger.kernel.org>; Wed, 16 Dec 2026 20:53:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pKFTsvw/RvhGYBZhlQkGxQiqbuD4xR24LKtrLeRPn/E=; b=Fc3UuMPiM3VCzQB5
	DxTfb3uxnjMSOKxv0Kz2dhpQEYyBv3QzjOKnrLMy8tLfgyZPecWM/drgh6CMgZHC
	KtbcP4CN9D9wtq2kCR81vJBHCMbEAW2cYSwsVYjUEjhwKCPrys6a9Zur0xP465lC
	nXcWM5uG3dHPJhwU6LKrXfXGx0KUDIIrogr0j7vbVFHFMFlDxgrJk/86eF1U19No
	KhX7ATR5xOYC4p0lMIR/bK46LoT94Xs0GcdYBFH6GlSB4htWmdyRjNkTjNvKVrjg
	U9RABWmIyt246kQm4bV3W2a49zCsGOwu0E6ljI2fLUXUoBqtxlxpUx/dGDxEl/GK
	rtyW2w==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkr46jyc7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Wed, 16 Dec 2026 20:53:57 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7cc37ee6562so479855137.1
        for <linux-remoteproc@vger.kernel.org>; Wed, 16 Dec 2026 12:53:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797454436; x=1798059236; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pKFTsvw/RvhGYBZhlQkGxQiqbuD4xR24LKtrLeRPn/E=;
        b=TCs/uTtveBl3v3KexiS0/89FVNa2Ut08/XmBytjnIrFR46Db50io/T93k/oo89GvE7
         bzK5gpq6iKKujy5RcKW9T1RAE17JhmS+w7bRY0GjMwU0OwC36rHO92+xqqkvcoU+OZm5
         5SnOIZXKjsSLOJsULvjif7f3dhqNqHFvJuP186pRknHv4QRa6R9Sn3lqTPnpnm0o0nGg
         6r4gmftBDlhYxRO6Rdfjxj8jHfHae/9HXyajDzEdJIzkirAtlwTgSyAmeQ5o+JaA/t4c
         CTcXund2jMpPE1LXDz7z9uJyHXs45pxThxaX+RM2PIRohh0OFzY30tvzt0+fhitiLw/2
         tIQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797454436; x=1798059236;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pKFTsvw/RvhGYBZhlQkGxQiqbuD4xR24LKtrLeRPn/E=;
        b=sskWoJyMeQn81Rx7t3PQCEUVggPslvhkKB+6/3QYG+wmNt7c7bzimKMBu/AixunFuH
         RB8dquRY9XhtSi8NPxM4mwubAwkMIu4kyiPMin3dU+DC1nYlI6S9/b9lCd0AXrVd8TLa
         n6lZx3pssjzcr6tDTPShCaEIxTtCSnbTAPbJ82LQE8TXFrIf6MPF/eacE3b9LEgawFn1
         unb6oLZJraTTb6yazscFbzzT5AKN66EgNjN09owZAZWlERFuki+BNfYk0X0ye7X4e9Mv
         aRvSd+bhdW8Rp7lPblzdkUpOxJ9NYWD+wTokd3BoWYlYYybTa4i7Tk63YpM8h1Apt0nw
         LVwg==
X-Gm-Message-State: AB4q+uEd2YILVU0pZXcEPBdugvn9kK6yr1FQKtj3Rh9svdoE5sLGcZzS
	wGeS4pYdilmVzIfotM5qAjlvb+KLCdf/FdrGOMkBbHlDZH9xUiH+P7ApwtruxJFB16vJK8Z+URn
	D5J6o6RW/+FV40RJ++cCs15zzr1X307o4wH8i/vSOKFDux4OM9L3q6v6ZoXVj6GhbbQu856PJI5
	aKK5l2dgc=
X-Gm-Gg: AZFdTZeD8tV/V3c16/iEAlkCcbzYYyHhk8Ta6LHN7uwRvKJ+shEK8Chc/zuIKmmQN3Z
	5Q7lM/3MxeXbBkHzTjhx6IPvGr2nLxhIaQe361WgFlx5j4UUx7obIPWd2iHbtKV5p4OW3pnxJRS
	9g4zwqf8q3+KBnDTczYY866ei9lpiDsxNmCAEltsR1J1yg01UZJResf1Q945sT3/sRWReH7Q36o
	ZnbIwC6ajZwOwqWonwmL251iyt1hENfsEIpAtCcewslNJ0Bl3LcAR0zQtASwir9zTcZOefhREeu
	L/yGFdv5KgWW/3yGRfr8whhF2DdlKd4j1r5R/aIbg/AePGAStZt9FQ4WydFjqfgq++GB2M2nkoA
	3c/fUGS3WJG1Z+aM4KIcM13YlR15uwj44H4Mk4nJHGSUsNJkWtK1izCdDVRZNorhoC22j4MWE1i
	eYP2W2jendz1FN2KfQx9jsWM1NGgWOiNbAPxZwqX76DRHOzbwOAWIKwAUkUOAgUs90FjP5kpCxz
	vdhOk1kApxZcg==
X-Received: by 2002:a05:6102:2c0b:b0:7db:38e7:a6f2 with SMTP id ada2fe7eead31-7dbd205c39cmr1392555137.1.1797454436385;
        Wed, 16 Dec 2026 12:53:56 -0800 (PST)
X-Received: by 2002:a05:6102:2c0b:b0:7db:38e7:a6f2 with SMTP id ada2fe7eead31-7dbd205c39cmr1392544137.1.1797454435879;
        Wed, 16 Dec 2026 12:53:55 -0800 (PST)
Received: from localhost (2a01cb0807de0d00b3e43f06996e032e.ipv6.abo.wanadoo.fr. [2a01:cb08:7de:d00:b3e4:3f06:996e:32e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm7841425f8f.58.2026.12.16.12.53.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 12:53:55 -0800 (PST)
From: =?utf-8?q?Lo=C3=AFc_Minier?= <loic.minier@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 21:53:35 +0100
Subject: [PATCH 1/4] remoteproc: qcom: Add a helper to get the SSR name of
 a remote processor
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261216-b4-fastrpc-ssr-defer-v1-1-f8c02fdbc0e1@oss.qualcomm.com>
References: <20261216-b4-fastrpc-ssr-defer-v1-0-f8c02fdbc0e1@oss.qualcomm.com>
In-Reply-To: <20261216-b4-fastrpc-ssr-defer-v1-0-f8c02fdbc0e1@oss.qualcomm.com>
To: arnd@arndb.de, gregkh@linuxfoundation.org, andersson@kernel.org,
        ekansh.gupta@oss.qualcomm.com, anandu.e@oss.qualcomm.com,
        srini@kernel.org, jianping.li@oss.qualcomm.com,
        mathieu.poirier@linaro.org
Cc: linux-remoteproc@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        shengchao.guo@oss.qualcomm.com, linux-kernel@vger.kernel.org,
        regressions@lists.linux.dev, dri-devel@lists.freedesktop.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3281;
 i=loic.minier@oss.qualcomm.com; h=from:subject:message-id;
 bh=xp7U1loY/KK6pmFngHnEHo2eUWmCx72cC4sHO3x9y00=;
 b=owEBbQKS/ZANAwAKAfEUCEwIYRERAcsmYgBrIvpb5QPjkiBlKVTR4FpsTg9yfjKE5wTfkhDf4
 aLiZZG94ReJAjMEAAEKAB0WIQTqch7pmdMTXwhg5UXxFAhMCGEREQUCayL6WwAKCRDxFAhMCGER
 EZOgD/0YtFvcX9veVsJTDK79ZCW/Af3l/4aLMBXXwC5xlJwy9JKsSbbk7ktpZqVlrW7qG4YfLq3
 9X2OVDusU6DfmDB8VoYDSQH9u5ZdCBEin3h8t0gWzLwEwlhXCBHtxaXkWoVp5DjAjHn9E5fmylN
 PQ3TFEhu4IPjAHU/2KhQIz3rft45+WfNUM/mn1A5Z2Amu6tQQGMsq4d1FcQcinMeREN6XBjHMlL
 nCw28Hs4V2EQvadYa9Qd1oE2xgjEJRWA2ZdS9rpdVrf2wABqreN3Hm+6rFyPSmN85v7gN4hAY/0
 3ggMnyJXp+fTkdqEUFJDSw+J20Dpc6cw4Nfg6N1rdo87rFbCjcv8g+ZI1PW39GMNCoC79kJ7i3n
 bvbSYbVTZne3BpzRBiTu64aETtp2HFBoYzkRGS6ApsDJipugTyNGyCKMXK0KOvVPBrIX51BKJQF
 EVGfFQjZWgQPWaPdLsav8xtXMeRWPfmqdxeDj1P+N56+KTtOvjcj/nZLDgJg2+j20zqECYX6SOd
 ymj2HC5Exrs4KYnKwNScJfiL40XFSTix2yPppKfgHH6e76YJp0EB6OWbHwszdkmBrNU0UR/qVs9
 CLkE/wiRYEe4IzwnsyjLkbUXCmiB3YCcJrlijmi856LbGYD7DL/SfTWgxyHJYKjZ7ZujRJ6lHLP
 jcnhnx6F/3j0n2Q==
X-Developer-Key: i=loic.minier@oss.qualcomm.com; a=openpgp;
 fpr=EA721EE999D3135F0860E545F114084C08611111
X-Authority-Analysis: v=2.4 cv=V4roQuni c=1 sm=1 tr=0 ts=6b22fa65 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=mpKhjw5kR-zmzE6V:21 a=xqWC_Br6kY4A:10
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=AzTlluPnwXtcn1ImYSQA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-GUID: -FqejeajxF1tqi0ape-5_zTCOxHewJLY
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4MyBTYWx0ZWRfX2DQg8iLfqmIh
 f9v4w4eBtAbgqLdlJRGpdASeuE6dbJIy58jx+fTOxBMoweN0g55uA1ZdcnC1g2zPVzAeJ+HPbdJ
 +EVnhBHBM7Hy6WF4RjOEXMi5TccLPsE=
X-Proofpoint-ORIG-GUID: -FqejeajxF1tqi0ape-5_zTCOxHewJLY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4MyBTYWx0ZWRfXzfSYxOjFQg/f
 hA5U2Z7Y9U6igLf0jm6TXLrcTyA5A2aLbE62Bz8hMuW7v1nibVcylhPotY3o5P9D1/yCSTU8/jF
 t7nt6TIz8FE+8yqc+FvLgp8qmrqC6JAuOD1k/ZraE13XXE3I57Yhm28T0wQWKnsguBmIXWALrgM
 dxQTEAw/FDtMHc3VfgNL/0t7LqKrAbs0LXrFeVa5KEUWGSwp4rGBiLW1Lb9lOBFsOOvqcoNLRTt
 G4AZ7ZlVB0zSd+GL7udiePmg1YT5uDptRss1tAFsmyrmI/7n3B0mUQYjc0nJ8W3iPyiDkhym7WP
 5pzGfxSRIzQV3p2XwQ9Z9JNJ0Fl1TOJsITSroFZKvZ6FjUsPFKFxxjyhNvQqvTiIeVSQxi980/d
 k8zzLPqJNkDj9E3UX9zpYQrLAHBEB5QxJk0ybRJQ4XG33mq+TsGIUsBLsnvN+weYLZnyQgOFkJK
 +1ljxKnOCyTZEUlCHfA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 phishscore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 clxscore=1011 malwarescore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160083

Clients register for the SSR events of a remote processor with
qcom_register_ssr_notifier(), by the SSR name its remoteproc driver
defines. The device tree doesn't carry this name, and the labels it has
for the processor don't match it reliably: e.g. on SC8280XP, the glink
edge of the first NSP is labeled "nsp0" and its FastRPC channel "cdsp",
while its SSR name is "cdsp0"; on Nord, the glink edges of the four CDSPs
are all labeled "cdsp". The current users hardcode the name of the one
processor they care about.

Add qcom_rproc_ssr_name(), which returns the SSR name of the remote
processor that a device is a child of, such as an rpmsg device of its
glink edge, so a driver that serves channels of several remote
processors can find their SSR events.

Cc: stable@vger.kernel.org
Signed-off-by: Loïc Minier <loic.minier@oss.qualcomm.com>
---
 drivers/remoteproc/qcom_common.c      | 28 ++++++++++++++++++++++++++++
 include/linux/remoteproc/qcom_rproc.h |  7 +++++++
 2 files changed, 35 insertions(+)

diff --git a/drivers/remoteproc/qcom_common.c b/drivers/remoteproc/qcom_common.c
index 5294e327f158..5cd4045b3369 100644
--- a/drivers/remoteproc/qcom_common.c
+++ b/drivers/remoteproc/qcom_common.c
@@ -528,6 +528,34 @@ void qcom_add_ssr_subdev(struct rproc *rproc, struct qcom_rproc_ssr *ssr,
 }
 EXPORT_SYMBOL_GPL(qcom_add_ssr_subdev);
 
+/**
+ * qcom_rproc_ssr_name() - SSR name of the remote processor of a device
+ * @dev:	device below a remoteproc, e.g. an rpmsg device of its glink edge
+ *
+ * The SSR name of a remote processor is defined by its remoteproc driver and
+ * may differ from the names of its other devices, such as its glink edge or
+ * the clients of its channels.
+ *
+ * Return: the name to pass to qcom_register_ssr_notifier() for the SSR events
+ * of the remote processor that @dev is a child of, or NULL if there is none.
+ */
+const char *qcom_rproc_ssr_name(struct device *dev)
+{
+	struct rproc_subdev *subdev;
+	struct rproc *rproc;
+
+	rproc = rproc_get_by_child(dev);
+	if (!rproc)
+		return NULL;
+
+	list_for_each_entry(subdev, &rproc->subdevs, node)
+		if (subdev->prepare == ssr_notify_prepare)
+			return to_ssr_subdev(subdev)->info->name;
+
+	return NULL;
+}
+EXPORT_SYMBOL_GPL(qcom_rproc_ssr_name);
+
 /**
  * qcom_remove_ssr_subdev() - remove subdevice as restart notification source
  * @rproc:	rproc handle
diff --git a/include/linux/remoteproc/qcom_rproc.h b/include/linux/remoteproc/qcom_rproc.h
index 82b211518136..f855d5722551 100644
--- a/include/linux/remoteproc/qcom_rproc.h
+++ b/include/linux/remoteproc/qcom_rproc.h
@@ -1,6 +1,7 @@
 #ifndef __QCOM_RPROC_H__
 #define __QCOM_RPROC_H__
 
+struct device;
 struct notifier_block;
 
 /**
@@ -28,6 +29,7 @@ struct qcom_ssr_notify_data {
 
 void *qcom_register_ssr_notifier(const char *name, struct notifier_block *nb);
 int qcom_unregister_ssr_notifier(void *notify, struct notifier_block *nb);
+const char *qcom_rproc_ssr_name(struct device *dev);
 
 #else
 
@@ -43,6 +45,11 @@ static inline int qcom_unregister_ssr_notifier(void *notify,
 	return 0;
 }
 
+static inline const char *qcom_rproc_ssr_name(struct device *dev)
+{
+	return NULL;
+}
+
 #endif
 
 #endif

-- 
2.53.0

