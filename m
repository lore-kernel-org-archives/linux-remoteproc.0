Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796639763;
	b=dE4wjtDZvfqwhkuS9Ly8auPMTTaoRXwytK76NsXInj720GBVt74mb3q2Ax9nEzjGsKKl
	 WnUZNzjgtbO3LNfSLgIbhH2lo0w7MbMKy45bzvzsLOfX9bT3PWFWQU3uTJjjE2MZGaSwI
	 6YN2FUtl0laTsH1ntLUr5DBTm/xnb+KmfAZHJ0O98fFAduHaYUTk53p33QJaE3ao1/JVI
	 YqMD9O0NiAxG1iSJZYeS4J1++FuqHd/Jo/DgavMRghG+VBBFdEySGBgXHwKr7cQ/Cz/EV
	 RDigzaAEFpcTh2yLlvaQo0TLeA6a3+BDgJJqCT0abosP7VXwoDrQRJ32SDIAyNX9DMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796639763;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=CMu+4sNcycUT5CnUqF3KtqutlNif+dkNaHKxWZ4EVAc=;
	b=oWB6Kyse44ak/DelSqjbgMJLoMRCDXlaDgrq0r0SB9pkLjuT5IzM6OTY032EzUMbVHSy
	 X17LxuHsDeZeZ7WWks0kIbhtORutQtrIiu4mGZnettFoRapJSPY4Fh/07Fv2pOgp9WwZD
	 Hdvt8Cg0CuoouP2SZKdBIk4YffDZG0Y7E2gv20TiJD5RckeC8Tstvrl8vzgu80MpQPHEc
	 ww6gu2Yf43bGY+YkB6r3ezPMi2s5YWyGKAdeG1ENb78Hp/srT24++QHy/BJd7yvFJTMhB
	 MTs6LbTg8BW7LTfI80K24S6qN7Sf3lsVnocvSxV+thgYrmXQXij8JCoPwsXLCYJ7e0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KUGyURHv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZjJxJ5FV;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D311606A324
	for <linux-remoteproc@vger.kernel.org>; Mon,  7 Dec 2026 10:36:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D311606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KUGyURHv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZjJxJ5FV
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AQCdB2828920
	for <linux-remoteproc@vger.kernel.org>; Mon, 7 Dec 2026 10:36:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	CMu+4sNcycUT5CnUqF3KtqutlNif+dkNaHKxWZ4EVAc=; b=KUGyURHvr03LW2yu
	a/CrA3iPw4ATH68LnQAmWVUe0Ecj5sWFgyp9+ofPASIlWv+ttI/QO9NpEMEQ4F3s
	AwGWXmMkrDNVVfK1tY1JeAyMijCkdiL/ldq1NcaIT2jdyft5i0i/a65nY+fWk4u3
	DE9/8/Gy7o4aSUQRXzMLEYVJ5JKyb9qSSD3yFh0PRSXFP6vJb7KMFokr5NLX3G36
	ECjpSip9PQaRYs8xH3Pys0lveEGPAqOPG4yN+iJAP6mvYBMbiOTxz77/4lIv5UeW
	BoLZLjAPXMgQmQGIxrymFXDCa19L9ADYKjmQxVFXeeIzee3OiZevzKsumlWRbart
	e9xPbg==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbjs70x1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Mon, 07 Dec 2026 10:36:02 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f03a137f6aso31224035ad.3
        for <linux-remoteproc@vger.kernel.org>; Mon, 07 Dec 2026 02:36:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796639762; x=1797244562; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CMu+4sNcycUT5CnUqF3KtqutlNif+dkNaHKxWZ4EVAc=;
        b=ZjJxJ5FVZRHvHvC3jWF1QWPrk6EbKbC5ekwGu0JezdP41Hk8jIo0ui/+biCYztn1ud
         38jWGERnCjhhYsGj4ocvhLtWvJiNeE16yf5y1TVwakUFr5yDsiTqKm9KhFASf8uZtYKE
         +/7IQKmW5XqAGgZ5Qs3rQ4/zVCs1Mz5n7CLkzSBqlm2F6B607rpRNS74GS4JNM3sjO5t
         MFx7M8o0Q+5mgyl5TJLubJkRuTomBg4vLsoKuQm417UeMoW8Chz4VLVN0CzR7Pi67XMi
         9GBqKTeW55G6tBsZeUEHZWVg5wFKu6JCHJl1rQDNdgqYF4wMe21yDfT6IoKGUAZP3DSo
         EfHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796639762; x=1797244562;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CMu+4sNcycUT5CnUqF3KtqutlNif+dkNaHKxWZ4EVAc=;
        b=wpvVmcS6uI/e59qs8HG+DyDyJ0acAiBst8g4i4w6vLxs1JYF6jDjGdJnpgF+S3XWz2
         w8QtH4SWTruEXbCUFTA1TDBbORWtH1kpfsC0y0NSxE4sDeDwaS55e5501zphFg5Ne7Qb
         ji6nGdjrqKb2uqFtlPIuVuX7Lu/+V0rnirVlV1hyTNhVEjEHfRef941yskUKMmPdmSmg
         y+dVyu13KKfCLsuyl6cjDmQ9CdY874z6T0UTKPhZ3bisJ8E2/caeX1tanPPCDzfu+SFg
         EVpDKdmjJKCFBimSCwT9fJa6lQZXFc9c1Rq7DL7cCAWmBzathrBG30vJtY6q7Bnf30dz
         +twQ==
X-Forwarded-Encrypted: i=1; AL+hErHBkOAfaPChCGg7Yxf+jiBspAKea/QPqbBr+DrNG+Gtj5Z33UsofgJYZ94Sq8NbqWHGxspAUVafUsProBHEzysn@vger.kernel.org
X-Gm-Message-State: AB4q+uHjMretg7YbVLhg8GhOzQu8AtgyGxhiKW5iQtKpyntTe/ZlyKg3
	iybg/9YRH5XdhebzGk/szLQTXJFKa7lnK2Dm1K+ZUtpFn2YvY2DomsFUPYDBsFKlGm7El3ahTan
	05Bl+Wyf+Ac2Bmvi6TuGKOsfpXXQEQ1BjHp2YkiG3fnKS1ZHjWRqa1yUErYGs6OgtEdnwqAre
X-Gm-Gg: AZFdTZdZboHg9mWaXiC26TzcipY6VMDwLtEiwQQQq0P0f0eVzk/vS6yQppspUTDTzUu
	Zo9I1U3rjOhmbMqRkvLxqeCMlhZM9S6Cd8IIAvaq19BPP11fYylxNmGHmYt8HDf2Lx8zmXrzEIr
	bAb6UPCBlsbdBhJ2MoR8l5DWmEqmTNQof9Fseljc7TUc1M3JmM6SeYSHxKvLT0zywo2TaToc3E1
	McW41diCIXAAYdEDGC4ODoKcnZjDwcy8zSzReoTjCGReN1ic4UK5ZZCuujFaesn8O2sockmEACy
	hDP2Bg+Mvz0T4edWbyASbjnHag3qn/nB0oNn72inviGLLDQH18C+h0TdZ3cWInIQ09PHN4uu3uN
	eKQoT+mwBlqfFH5GYQQLLD5ilm40Al2MeznwV1KrQwQdR1tFB800wZnW21UQqAJUBnZRU45iLlw
	r1IPIwevZTwUfteW/1BoUy9EYNUQJ5ldwka7CC6cQ8MH5OgPTw6l+uBhNdXO2t
X-Received: by 2002:a17:903:1b4d:b0:2f0:22fe:65e5 with SMTP id d9443c01a7336-2f1ba231805mr95634705ad.60.1796639762026;
        Mon, 07 Dec 2026 02:36:02 -0800 (PST)
X-Received: by 2002:a17:903:1b4d:b0:2f0:22fe:65e5 with SMTP id d9443c01a7336-2f1ba231805mr95634465ad.60.1796639761554;
        Mon, 07 Dec 2026 02:36:01 -0800 (PST)
Received: from hu-ajainp-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7960dc9sm48736065ad.58.2026.12.07.02.35.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 02:36:01 -0800 (PST)
From: Anvesh Jain P <anvesh.p@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 16:05:34 +0530
Subject: [PATCH 2/2] remoteproc: qcom: support named secondary GLink edge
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-glink_support_secondary_channel-v1-2-81c225fc3dc4@oss.qualcomm.com>
References: <20261207-glink_support_secondary_channel-v1-0-81c225fc3dc4@oss.qualcomm.com>
In-Reply-To: <20261207-glink_support_secondary_channel-v1-0-81c225fc3dc4@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Anvesh Jain P <anvesh.p@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796639749; l=5711;
 i=anvesh.p@oss.qualcomm.com; s=20260313; h=from:subject:message-id;
 bh=3TGVu4BewtnVFpbZefkC+2/ROH1CdCV6sTQT2sT2Ggk=;
 b=0MmKk90juxfrLXl3A/CZLUqD8ppZEIfaN0tRNgpkHzeeGsryfktIMCPTjUT9szYj+JovbF5hu
 jkot0InMjoGCGMRG5oahvSqut7rtTNpjxN4S5qFGvwacrRcqkzHq9/U
X-Developer-Key: i=anvesh.p@oss.qualcomm.com; a=ed25519;
 pk=8o9EG7gkPe2Er9y9UVCx8MTdcFCwU8Pa54hBZPuduXE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMiBTYWx0ZWRfX+1Nd3g3LKjt4
 AVAVHRaeLD8gdDxl48KsMy4C95ixWc+XtQRLU0YOBgHLJJIRPMoEkeh6mlDd1LFDQ9w55gtOM6t
 /Zro/vDNyP1jIuMQ1F/Ywbd9ugKG3CNbprFbF7xS82vScAd5IbwqDls34nSeLJQzRN4CfwbihnA
 GiehJUs3sENsA/KTS7La9pMMXLSOIO/RNQGlzjQBCwTfmCm2mRYZdA5a0z9piSe23rPuFNAnVVN
 8RttHH2eWMPq+W12SHeCC8cfGuCQGi4ID2/X3M2p7FFjFMe8m/XDUdiavsz+IxEmYaMYn/FSrMe
 0wZOmsKQNf9oJHpM+/ZasleyXN+I861YkhP9B69wm+sY3pIlyxkl2bw5QR8U6g7lc+pmc10oyYc
 ybgQ55xmDVCot3TeRS80rEWkOmWAPvuz2lXttKCbv3obgibYISV0smkQD1GReN0vkdEFmckpamb
 2oDFaysaHs8azhMNl9A==
X-Authority-Analysis: v=2.4 cv=OqzaWC/t c=1 sm=1 tr=0 ts=6b168c12 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=ukydbnL9IrNDGH0I4cQA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMiBTYWx0ZWRfX9v5lhUt79u8Y
 RtiGF0Pcofi5oz8hogkHWYRJ00ng86qRdFuriiunrqawGOHlXnLxBnyxSN2AV5Gx8BY6DvePyqy
 WsQ4QPQMHmTsFpvl2rCRmkdR2t+8wMU=
X-Proofpoint-ORIG-GUID: dpx1yRgKJsCohmQiW4VCSutgogPHGxQF
X-Proofpoint-GUID: dpx1yRgKJsCohmQiW4VCSutgogPHGxQF
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 suspectscore=0 lowpriorityscore=0
 spamscore=0 clxscore=1015 bulkscore=0 phishscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070032

Add a helper that registers a GLink subdevice from a named child node,
while keeping the existing glink-edge lookup unchanged. This allows a
remoteproc to register an additional GLink edge alongside the default and
have both edges follow the normal subdevice lifecycle, including cleanup
on probe failure and removal.

Signed-off-by: Anvesh Jain P <anvesh.p@oss.qualcomm.com>
---
 drivers/remoteproc/qcom_common.c   | 38 +++++++++++++++++++++++++++++---------
 drivers/remoteproc/qcom_common.h   |  2 ++
 drivers/remoteproc/qcom_q6v5_pas.c |  9 +++++++++
 3 files changed, 40 insertions(+), 9 deletions(-)

diff --git a/drivers/remoteproc/qcom_common.c b/drivers/remoteproc/qcom_common.c
index 5294e327f158..460e298f60b1 100644
--- a/drivers/remoteproc/qcom_common.c
+++ b/drivers/remoteproc/qcom_common.c
@@ -237,18 +237,12 @@ static void glink_subdev_unprepare(struct rproc_subdev *subdev)
 	qcom_glink_ssr_notify(glink->ssr_name);
 }
 
-/**
- * qcom_add_glink_subdev() - try to add a GLINK subdevice to rproc
- * @rproc:	rproc handle to parent the subdevice
- * @glink:	reference to a GLINK subdev context
- * @ssr_name:	identifier of the associated remoteproc for ssr notifications
- */
-void qcom_add_glink_subdev(struct rproc *rproc, struct qcom_rproc_glink *glink,
-			   const char *ssr_name)
+static void __qcom_add_glink_subdev(struct rproc *rproc, struct qcom_rproc_glink *glink,
+				    const char *ssr_name, const char *node_name)
 {
 	struct device *dev = &rproc->dev;
 
-	glink->node = of_get_child_by_name(dev->parent->of_node, "glink-edge");
+	glink->node = of_get_child_by_name(dev->parent->of_node, node_name);
 	if (!glink->node)
 		return;
 
@@ -265,8 +259,34 @@ void qcom_add_glink_subdev(struct rproc *rproc, struct qcom_rproc_glink *glink,
 
 	rproc_add_subdev(rproc, &glink->subdev);
 }
+
+/**
+ * qcom_add_glink_subdev() - try to add a GLINK subdevice to rproc
+ * @rproc:	rproc handle to parent the subdevice
+ * @glink:	reference to a GLINK subdev context
+ * @ssr_name:	identifier of the associated remoteproc for ssr notifications
+ */
+void qcom_add_glink_subdev(struct rproc *rproc, struct qcom_rproc_glink *glink,
+			   const char *ssr_name)
+{
+	__qcom_add_glink_subdev(rproc, glink, ssr_name, "glink-edge");
+}
 EXPORT_SYMBOL_GPL(qcom_add_glink_subdev);
 
+/**
+ * qcom_add_glink_subdev_named() - try to add a named GLINK subdevice to rproc
+ * @rproc:	rproc handle to parent the subdevice
+ * @glink:	reference to a GLINK subdev context
+ * @ssr_name:	identifier of the associated remoteproc for ssr notifications
+ * @node_name:	name of the associated glink-edge device node
+ */
+void qcom_add_glink_subdev_named(struct rproc *rproc, struct qcom_rproc_glink *glink,
+				 const char *ssr_name, const char *node_name)
+{
+	__qcom_add_glink_subdev(rproc, glink, ssr_name, node_name);
+}
+EXPORT_SYMBOL_GPL(qcom_add_glink_subdev_named);
+
 /**
  * qcom_remove_glink_subdev() - remove a GLINK subdevice from rproc
  * @rproc:	rproc handle
diff --git a/drivers/remoteproc/qcom_common.h b/drivers/remoteproc/qcom_common.h
index b0e7e336d363..5d0acbf30e0a 100644
--- a/drivers/remoteproc/qcom_common.h
+++ b/drivers/remoteproc/qcom_common.h
@@ -48,6 +48,8 @@ void qcom_minidump(struct rproc *rproc, unsigned int minidump_id,
 
 void qcom_add_glink_subdev(struct rproc *rproc, struct qcom_rproc_glink *glink,
 			   const char *ssr_name);
+void qcom_add_glink_subdev_named(struct rproc *rproc, struct qcom_rproc_glink *glink,
+				 const char *ssr_name, const char *node_name);
 void qcom_remove_glink_subdev(struct rproc *rproc, struct qcom_rproc_glink *glink);
 
 int qcom_register_dump_segments(struct rproc *rproc, const struct firmware *fw);
diff --git a/drivers/remoteproc/qcom_q6v5_pas.c b/drivers/remoteproc/qcom_q6v5_pas.c
index a0807615b0e7..1b11341d69b4 100644
--- a/drivers/remoteproc/qcom_q6v5_pas.c
+++ b/drivers/remoteproc/qcom_q6v5_pas.c
@@ -153,6 +153,7 @@ struct qcom_pas {
 	u64 region_assign_owners[MAX_ASSIGN_COUNT];
 
 	struct qcom_rproc_glink glink_subdev;
+	struct qcom_rproc_glink glink_subdev_secondary;
 	struct qcom_rproc_subdev smd_subdev;
 	struct qcom_rproc_pdm pdm_subdev;
 	struct qcom_rproc_ssr ssr_subdev;
@@ -1279,6 +1280,12 @@ static int qcom_pas_probe(struct platform_device *pdev)
 		goto detach_proxy_pds;
 
 	qcom_add_glink_subdev(rproc, &pas->glink_subdev, desc->ssr_name);
+	qcom_add_glink_subdev_named(rproc, &pas->glink_subdev_secondary,
+				    desc->ssr_name, "glink-edge-secondary");
+	/* Both edges share the same subsystem SSR notification. */
+	if (pas->glink_subdev.subdev.unprepare)
+		pas->glink_subdev_secondary.subdev.unprepare = NULL;
+
 	qcom_add_smd_subdev(rproc, &pas->smd_subdev);
 	qcom_add_pdm_subdev(rproc, &pas->pdm_subdev);
 	pas->sysmon = qcom_add_sysmon_subdev(rproc, desc->sysmon_name, desc->ssctl_id);
@@ -1324,6 +1331,7 @@ static int qcom_pas_probe(struct platform_device *pdev)
 deinit_remove_pdm_smd_glink:
 	qcom_remove_pdm_subdev(rproc, &pas->pdm_subdev);
 	qcom_remove_smd_subdev(rproc, &pas->smd_subdev);
+	qcom_remove_glink_subdev(rproc, &pas->glink_subdev_secondary);
 	qcom_remove_glink_subdev(rproc, &pas->glink_subdev);
 	qcom_q6v5_deinit(&pas->q6v5);
 detach_proxy_pds:
@@ -1351,6 +1359,7 @@ static void qcom_pas_remove(struct platform_device *pdev)
 
 	qcom_q6v5_deinit(&pas->q6v5);
 	qcom_pas_unassign_memory_region(pas);
+	qcom_remove_glink_subdev(pas->rproc, &pas->glink_subdev_secondary);
 	qcom_remove_glink_subdev(pas->rproc, &pas->glink_subdev);
 	qcom_remove_sysmon_subdev(pas->sysmon);
 	qcom_remove_smd_subdev(pas->rproc, &pas->smd_subdev);

-- 
2.34.1

