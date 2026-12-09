Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844390;
	b=d2qmpkCdX5V4/vktB/yMIAHhnx7p0dcHfVxinYT8pd568+ECCfITJLHRPEDheOr6MW+e
	 ml/rmP5ZsG/fOvavnU/ApeVaIbbxwF31SXHCs6XeJTtP2a9gCbHgMxeeT+slrXRtArcal
	 EeLQCGqPLOO64z/lhJb8oGE2wpJkacc29G79stC6eNC55DMNdLzMqv/1eJW6BmpnQYkys
	 U6PC1HRZQlcHkzowNX3TerwGm847b9Id1eFJa7HAjTMFjlzWZwTY3kY288whnbjvyOELE
	 bsF3F91W2zs4mjeP75rugi2+w5Ugy5gm9XLuBXyV/Piv5wmR9ilcFVv6e0d1yfLaB1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844390;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=J9zelvfkRzWDv38uYA7r4ylfWsriF8ohaU82kQQxNhM=;
	b=TN6pHRezYwbabW880zjno1xjeB2VdgI+GG07I/EusuAbEBT+BfiY382P18kegXsY5Rj2
	 v9GiQ0h3v4wFe0UvFZhpD6yliMDMKvWikyqYwmdhGaBzIYTazlDrGA9i9vCJtsaDWk/jA
	 rdW7FMIgnU+kUIF5udYGxNF9W5GnkPFObhXkNftsxapG6e10KmIU9tT+qe8pRmLW3h4ME
	 o89Y5vr3IlRNd/jAY3JAMQ3S5weuZu9DxRAA0U+2IGHBaL4QTz4k2sdgoSuhlV+Uh9mxq
	 p/19HY35DX2F9omKuTMSkr4uLDFXVD+K4etdZXZUqmzdMZ4J8xutyTvXljrJSMjH1rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=idX8oFrx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IVNeSJfN;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FD63606A327
	for <linux-remoteproc@vger.kernel.org>; Wed,  9 Dec 2026 19:26:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FD63606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=idX8oFrx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IVNeSJfN
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9H9sYk3135973
	for <linux-remoteproc@vger.kernel.org>; Wed, 9 Dec 2026 19:26:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=J9zelvfkRzW
	Dv38uYA7r4ylfWsriF8ohaU82kQQxNhM=; b=idX8oFrxtP+tRdNiZW0Q8n7gh9a
	Qldf/jWlTY5C2soimiW739BlXQlabxOhcIDe1Z5V34J7l1UNwgxWCvnYj6qWGq0l
	7vAUI2LAqV9qgW8CWU8cilXHAIEFdpoxKpUulcNrkj83FSogooMIy1lkTd2RJZu8
	hsksGD3xfnYsL72/PpA/NQ+mCuey8ccpgrM8peUnJVn0BfDZtqvbgl0N6ebTitSs
	HmOqOM95tggpvrIrlo8D1HV9bsOGIMgY3BhMTI2C1EgTS+HDYeluqyg/mAWiEsKV
	Ha28X/Wq2vF8X5FK5Tpl62i4mKL1eESJtvZmGMg3wT788nlCRMYiQrRtVbw==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfb520pg4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Wed, 09 Dec 2026 19:26:28 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b41e8c1ac0so639312a91.2
        for <linux-remoteproc@vger.kernel.org>; Wed, 09 Dec 2026 11:26:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796844387; x=1797449187; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J9zelvfkRzWDv38uYA7r4ylfWsriF8ohaU82kQQxNhM=;
        b=IVNeSJfNOcudGOcDKuvEhnkd8zafpbLzoynfZ1Je0GYJe/Nm9fngIbxnkXwtWpZNet
         Tk1lTOa9WJyyH/i/938oQMwrRU085fyEb2yH6wu5KL9pxA2rk5upVmeuM46eJf7LkSAG
         52zuLJ6tGpCMGJnytchNzOB22F4WquagxRS2wPgawGmqP0FXJpeA6kq5bpNg8YIaegiH
         i92S17jjdxvu/PciQsDiivhTXrh7S0qHDBL74nlLbrPuU7MGWDtihhwN4zitWP2KFaO6
         fGpTwqBw7ECjNv46ZI4FoPZixubzYuxctOdjugayRh6oYS51WmTXPfi9yIpPrMx456il
         oE1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844387; x=1797449187;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=J9zelvfkRzWDv38uYA7r4ylfWsriF8ohaU82kQQxNhM=;
        b=P/7CCqSVkwBGp43ejwgZ++5UP2lGa0Rf6fN8eOeeCdBv5Oaz6QDseptceyaFNLwERI
         +5lTdMOvfLTG59pbM30+30VFnzxScFpmzFWoZPwza0zG4jiGAeeECwstbvFsfqgb6Y5i
         mK9oo83xLyIJgRrswoHjFvjjiRSbAYyUCvJH4+6EqbkJQL6rhHTEVInJqzePvj0GWWZt
         twZ4pxFdpnKQol8Va1g+WS0IseC8qU7U5kD4hKRCjmcVemqwmqZxTOKZ5I3qvPwmVQLB
         LMUEYIvMEQsG97GiB0DZcEnynGB4HINE+WnSCsPu3RP5DF1h9pJ+Rm0/lWCm7vvBOr16
         bUIQ==
X-Forwarded-Encrypted: i=1; AL+hErHDRzHvLz9/edhz60q3WFX+w/BNpmz1GCjyYrRQeH0yr3IHLs0regalyC2Pv3PK+Tqh4vbfGx5TwKr9KODs0FNx@vger.kernel.org
X-Gm-Message-State: AB4q+uFRTDtC3/P2PaLnotDJwLvmvb+FVNyNqt0SeqD4dYc2dAW2Kdn8
	Hw9jBTIDSvqIcgn4r3XzrF7ItbPAmU5cysqBuzieH6Sip5m2jBMNIVD2WCjHVRu1Gd5K3uHYnaM
	6YPGTHWJRFlT8l1NhuacJdbG4D01OJwLgdt2aKaDclo0krWc+7ekm5Q4NyUGESERUK591NIiT
X-Gm-Gg: AZFdTZdl20NaOHmGh7EsVZ374nRzxVvuxcxoJ1xD91L0hWk3MeSX5GsyQ2FxwZwQnxt
	OaeGmziaweceNV26ojvc8eXJ1SS7qxBtl0tpEkAj8r+cuZOEuTKp+h8EfGLA8R8/ZT8Qdz5bhxG
	2lJTSYFRV2dAIvM2+/vlZYvRtLzfsqFVDsk7UZMUgqx25zpLqwZ2SuKJQiXG1SQ0+AiXudEosHw
	FjsGXB2dGNPb2lDg0DzMgiukpuN/+jAAxGdCiXKK8ynm3p/c2O6g4IonaC78YdqNYYAFGO+p0zz
	bA5N3/OKrrNXU0IPULYRSVZynpTql7khpxAXPWaiKUUsX8qMFLON5pP1BOjcu2rFGSP9hGNg/vI
	AZf19Rg74VoqQu8mrRllBkpwEMQV/xHtlKjVGmIMBB3Ob+F5MADoYeEqZ5E5PLzBA/771avu0tp
	jo
X-Received: by 2002:a17:90b:4a8b:b0:3ac:adce:60be with SMTP id 98e67ed59e1d1-3b86f361753mr4188165a91.21.1796844386732;
        Wed, 09 Dec 2026 11:26:26 -0800 (PST)
X-Received: by 2002:a17:90b:4a8b:b0:3ac:adce:60be with SMTP id 98e67ed59e1d1-3b86f361753mr4188116a91.21.1796844386024;
        Wed, 09 Dec 2026 11:26:26 -0800 (PST)
Received: from hu-mojha-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89d40b83esm483569a91.11.2026.12.09.11.26.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:26:25 -0800 (PST)
From: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
To: Sumit Garg <sumit.garg@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>, David Airlie <airlied@gmail.com>,
        Simona Vetter <simona@ffwll.ch>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        "Bryan O'Donoghue" <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Alex Elder <elder@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Jeff Johnson <jjohnson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: Abel Vesa <abelvesa@kernel.org>, Sean Paul <sean@poorly.run>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-media@vger.kernel.org,
        netdev@vger.kernel.org, linux-wireless@vger.kernel.org,
        ath12k@lists.infradead.org, linux-remoteproc@vger.kernel.org,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Subject: [PATCH v4 8/9] soc: qcom: mdt_loader: remove qcom_mdt_load()
Date: Thu, 10 Dec 2026 00:54:50 +0530
Message-ID: <20261209192451.2978605-9-mukesh.ojha@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209192451.2978605-1-mukesh.ojha@oss.qualcomm.com>
References: <20261209192451.2978605-1-mukesh.ojha@oss.qualcomm.com>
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
X-Proofpoint-GUID: uhmcu2UFm60wAAIvMjcySXHZaiff7o-p
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA3MyBTYWx0ZWRfX53rDN9SGLIC0
 NQNOrGz83dgkH5Y5sGIi/eKhEeq7QH86nDG8Vi6Wu6xLd3UCQV/pk4lKJSF4L/Bu8tcAJBTkP97
 ZNFx06887R79tbZBOh52brUGBOqWFD7atVTc+8hZ8l81SzxkyRZjvrE5c4iky7cr2nV49bjqtkG
 EQeRf70kcWeYaPQn5maLr2bUBTfJvyEpTM3nsUB4erj9aE7sBAPvcYYSvO8r5mjzmr+T+QK/CZ6
 KZqLPR5ImTp+4stmCZECLsg0Yexo0wvjkNwgWHUgB3hBPweUYQTPR9fKuOs1K0pPYJs4iOqzoXh
 cB2ZVIel5toKeZOTJJpnk7UhJMGa+CZ6BTc6fPEtiX2n/qlM9yz9h3HA0wj0nVVN31B0SQYmBuD
 kOdvXQtGbNAsVhoe7RJTiZRt3otg56uv7PyaN8UHnEeacGSBfK+bJh2Lld0axMPmo2aj1JJr40k
 IOSa1/Z4ae380hitJhQ==
X-Proofpoint-ORIG-GUID: uhmcu2UFm60wAAIvMjcySXHZaiff7o-p
X-Authority-Analysis: v=2.4 cv=GZSCDgXL c=1 sm=1 tr=0 ts=6b19ab64 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=GTbpKQ6npsRNubDcNtEA:9 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA3MyBTYWx0ZWRfX9Ik53cjJO/Wq
 HYZZvLcAg8JzK4o8QhK0I5AvJ5Tfj0pAnO0i2P0U7iofPVuLJj0CgoVEWVCr5QQ15TgqE0LtgY0
 JjKclijGZsULr2122LTgQsZlfmIDX8o=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 malwarescore=0 spamscore=0
 clxscore=1015 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090073

All callers have been migrated to qcom_mdt_pas_load(), which takes an
explicit qcom_pas_context instead of a raw pas_id and delegates memory
setup to the context.  Remove the now-unused qcom_mdt_load() wrapper
along with its EXPORT_SYMBOL_GPL and header declaration.

Signed-off-by: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
---
 drivers/soc/qcom/mdt_loader.c       | 59 ++++++++++-------------------
 include/linux/soc/qcom/mdt_loader.h | 12 ------
 2 files changed, 19 insertions(+), 52 deletions(-)

diff --git a/drivers/soc/qcom/mdt_loader.c b/drivers/soc/qcom/mdt_loader.c
index c6ec67e1da09..fd638833b17e 100644
--- a/drivers/soc/qcom/mdt_loader.c
+++ b/drivers/soc/qcom/mdt_loader.c
@@ -329,7 +329,8 @@ static bool qcom_mdt_bins_are_split(const struct firmware *fw)
  * @dev:	device handle to associate resources with
  * @fw:		firmware object for the mdt file
  * @fw_name:	name of the firmware, for construction of segment file names
- * @mem_region:	allocated memory region to load firmware into
+ * @mem_region:	virtual address of the memory region to load firmware into,
+ *		or NULL to have the region mapped internally with ioremap_wc()
  * @mem_phys:	physical address of allocated memory region
  * @mem_size:	size of the allocated memory region
  * @reloc_base:	adjusted physical address after relocation
@@ -344,6 +345,7 @@ int qcom_mdt_load_no_init(struct device *dev, const struct firmware *fw,
 	const struct elf32_phdr *phdrs;
 	const struct elf32_phdr *phdr;
 	const struct elf32_hdr *ehdr;
+	void __iomem *mapped = NULL;
 	phys_addr_t mem_reloc;
 	phys_addr_t min_addr = PHYS_ADDR_MAX;
 	ssize_t offset;
@@ -353,12 +355,22 @@ int qcom_mdt_load_no_init(struct device *dev, const struct firmware *fw,
 	int ret = 0;
 	int i;
 
-	if (!fw || !mem_region || !mem_phys || !mem_size)
+	if (!fw || !mem_phys || !mem_size)
 		return -EINVAL;
 
 	if (!mdt_header_valid(fw))
 		return -EINVAL;
 
+	if (!mem_region) {
+		mapped = ioremap_wc(mem_phys, mem_size);
+		if (!mapped) {
+			dev_err(dev, "unable to map memory region: %pa+%zx\n",
+				&mem_phys, mem_size);
+			return -ENOMEM;
+		}
+		mem_region = (__force void *)mapped;
+	}
+
 	is_split = qcom_mdt_bins_are_split(fw);
 	ehdr = (struct elf32_hdr *)fw->data;
 	phdrs = (struct elf32_phdr *)(fw->data + ehdr->e_phoff);
@@ -437,39 +449,13 @@ int qcom_mdt_load_no_init(struct device *dev, const struct firmware *fw,
 	if (reloc_base)
 		*reloc_base = mem_reloc;
 
+	if (mapped)
+		iounmap(mapped);
+
 	return ret;
 }
 EXPORT_SYMBOL_GPL(qcom_mdt_load_no_init);
 
-/**
- * qcom_mdt_load() - load the firmware which header is loaded as fw
- * @dev:	device handle to associate resources with
- * @fw:		firmware object for the mdt file
- * @fw_name:	name of the firmware, for construction of segment file names
- * @pas_id:	PAS identifier
- * @mem_region:	allocated memory region to load firmware into
- * @mem_phys:	physical address of allocated memory region
- * @mem_size:	size of the allocated memory region
- * @reloc_base:	adjusted physical address after relocation
- *
- * Returns 0 on success, negative errno otherwise.
- */
-int qcom_mdt_load(struct device *dev, const struct firmware *fw,
-		  const char *fw_name, int pas_id, void *mem_region,
-		  phys_addr_t mem_phys, size_t mem_size,
-		  phys_addr_t *reloc_base)
-{
-	int ret;
-
-	ret = __qcom_mdt_pas_init(dev, fw, fw_name, pas_id, mem_phys, NULL);
-	if (ret)
-		return ret;
-
-	return qcom_mdt_load_no_init(dev, fw, fw_name, mem_region, mem_phys,
-				     mem_size, reloc_base);
-}
-EXPORT_SYMBOL_GPL(qcom_mdt_load);
-
 /**
  * qcom_mdt_pas_load - Loads and authenticates the metadata of the firmware
  * (typically contained in the .mdt file), followed by loading the actual
@@ -489,21 +475,14 @@ EXPORT_SYMBOL_GPL(qcom_mdt_load);
 int qcom_mdt_pas_load(struct qcom_pas_context *ctx, const struct firmware *fw,
 		      const char *firmware, phys_addr_t *reloc_base)
 {
-	void __iomem *mem_region;
 	int ret;
 
 	ret = __qcom_mdt_pas_init(ctx->dev, fw, firmware, ctx->pas_id, ctx->mem_phys, ctx);
 	if (ret)
 		return ret;
 
-	mem_region = qcom_pas_ctx_map(ctx);
-	if (!mem_region)
-		return -ENOMEM;
-
-	ret = qcom_mdt_load_no_init(ctx->dev, fw, firmware, (__force void *)mem_region,
-				    ctx->mem_phys, ctx->mem_size, reloc_base);
-	iounmap(mem_region);
-	return ret;
+	return qcom_mdt_load_no_init(ctx->dev, fw, firmware, NULL,
+				     ctx->mem_phys, ctx->mem_size, reloc_base);
 }
 EXPORT_SYMBOL_GPL(qcom_mdt_pas_load);
 
diff --git a/include/linux/soc/qcom/mdt_loader.h b/include/linux/soc/qcom/mdt_loader.h
index 74886f772d46..f49de7b388bc 100644
--- a/include/linux/soc/qcom/mdt_loader.h
+++ b/include/linux/soc/qcom/mdt_loader.h
@@ -15,10 +15,6 @@ struct qcom_pas_context;
 #if IS_ENABLED(CONFIG_QCOM_MDT_LOADER)
 
 ssize_t qcom_mdt_get_size(const struct firmware *fw);
-int qcom_mdt_load(struct device *dev, const struct firmware *fw,
-		  const char *fw_name, int pas_id, void *mem_region,
-		  phys_addr_t mem_phys, size_t mem_size,
-		  phys_addr_t *reloc_base);
 
 int qcom_mdt_pas_load(struct qcom_pas_context *ctx, const struct firmware *fw,
 		      const char *firmware, phys_addr_t *reloc_base);
@@ -37,14 +33,6 @@ static inline ssize_t qcom_mdt_get_size(const struct firmware *fw)
 	return -ENODEV;
 }
 
-static inline int qcom_mdt_load(struct device *dev, const struct firmware *fw,
-				const char *fw_name, int pas_id,
-				void *mem_region, phys_addr_t mem_phys,
-				size_t mem_size, phys_addr_t *reloc_base)
-{
-	return -ENODEV;
-}
-
 static inline int qcom_mdt_pas_load(struct qcom_pas_context *ctx,
 				    const struct firmware *fw, const char *firmware,
 				    phys_addr_t *reloc_base)
-- 
2.56.1

