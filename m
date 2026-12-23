Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798010561;
	b=QHwh/6077g898QcCjdXM+lvm4cASLUNeXRx1wmS3Lttihi87e+MifXFKOnQ8FENg+vd/
	 FQQk7mPnXl2BzG2CojXP6fQC/XibO4nObH9FUTNjLxNWovdXftYasnYJZJlqFCpyyGBde
	 r5x9eoe12kkakYsH6ogSYSxS+g8dd+pjNiT4+WTr6xnbjbnWRdeUYzo7h+LSZcoRkq6Ch
	 wRugWN2i2oSkaA8ekzAOwMn8+nd4ZzAQohwTWQZzpAGqe2Id9Sg1EO3fPXxcOVEj4k3de
	 +W9R5UYRa3VF3XS9kRmSWUJnyxKk+dCjpBL61zVEW6APozaU3bFlFf6MRaMrhDQECzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798010561;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:To:Cc:X-Mailer:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3kFuNqiqQVYJL78VDjd1CBSH6cHfAMlWiuh9uvHCXsk=;
	b=2WLmiHqIv+cjpsE1nQlUVNTi8I4kh2jZCQebHcHOVHk10cwEEUO2aaeN5C9310IsEgep
	 PXkHZBYNyx1MHseYg3xPb+4BFVZKVVu/50U76vCR1wtyx2e4ZEfoKk5Mo7mEcx7i77d2V
	 SSah+JxWfJ+zJcJQ+YTPjNYFX+52occ5PosPPHlszql0vejCFCPvGyzTdSoPrmbG5BqS2
	 1vaad918loYOv9hanIxF9+PpkANKv89r/nxbzkBzM9kUZgzi0i7bfY0zMH+xd86bkbtMN
	 jiUk07h7X2htcketgSFPvRSYCrSyIugHwX0uRMHxgdEIhYiCNRlkGE/ju8Mm308MlCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LVB5vu7q;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hWN6E1kS;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A2C8606A339
	for <linux-remoteproc@vger.kernel.org>; Wed, 23 Dec 2026 07:22:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A2C8606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LVB5vu7q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hWN6E1kS
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN41CCJ1349487
	for <linux-remoteproc@vger.kernel.org>; Wed, 23 Dec 2026 07:22:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=3kFuNqiqQVYJL78VDjd1CB
	SH6cHfAMlWiuh9uvHCXsk=; b=LVB5vu7qXTPazu8HbqcLaKUleVYFqWui9FMIFs
	3eVdzAO8ABzfXcnTnJZ/MK3aOmfhcDjwKpN0NMbkUpdTuAgHfhmUcM5iCQERJeyU
	YVgB2gf2YeX53R3Z9U3NiLlPQ/iXKc4SNJPZ4MYHOnHGU0PioxCGQGfxf6xRIWth
	NfV2wFzXVIChK/JBJ76lWWFKC1i42ShFIHUx+tUmw8xN1DuQ7XHmZJ3xS9LmPz+T
	IztmoY8K2BueEVrqBxj0ypBCVHWnXs03c5cOO7j8AVh7WkoXW6zeOjYQJ+nShRRl
	T9InS27web5dYQHEwzMGcWl3mKd+CcacHo+qD2IzvIiUmXpA==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr0bg9w85-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Wed, 23 Dec 2026 07:22:39 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f55dc6138cso16063885ad.0
        for <linux-remoteproc@vger.kernel.org>; Tue, 22 Dec 2026 23:22:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798010558; x=1798615358; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3kFuNqiqQVYJL78VDjd1CBSH6cHfAMlWiuh9uvHCXsk=;
        b=hWN6E1kSlzwMBdfSKyMcKVQ0ae3kv65X+AldLlcYjq5vQk4bbSyegqhYiE/vVLqK0E
         2bRVbekmPaqWAwurUzmRWuU9gnqcpeZ+U8T7tsAvgweAy7S69oSyXFk8/ctAR7vQ/E1l
         UYmyGzT1zfapERb7/oZpF+zd7Mp3bJmNhC2YvNy+lBV53bAO0RKVwhwpsZUc2j/usk3k
         wI6/1SO7KuRrJxldkywB9DGmYQOb04p5OAzDfBQSUpj3hIGFSfH9Ja9LL6YavWjEYs8c
         voGhpgUbGxeCfAkHKC3SaMQqUUlp1FU1c8n67IuRN0+xm2QkZlfFpW0tUTGcYStH30hc
         MeYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798010558; x=1798615358;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=3kFuNqiqQVYJL78VDjd1CBSH6cHfAMlWiuh9uvHCXsk=;
        b=1VpZhD3R+gRWcT0/v5FE1k7JrkEmsE1lgSPhocRQiWCfFLQxzsx93RsEYwlykC+F8t
         Csq9RjNsqZb9JlZLjV5q3GtYMhHSHjRuzmGsnqXwytjVG9OAZQzdNDvI5ZCOZOIcX0mE
         2GSaiCoXsptX5jqvUTK0udbvMwlGdGEMqsZ3gTTP4JLgk+fAn+VNTE9nT2VIDrlP3SU4
         UlT9oMrV7EYjVXHxV4YH+TGYgF+mQh4KkOCfedoNcoSSymwccz9PjSXiF2iTW957tUMZ
         Y88xF/6U0Bc2+DeS8C9620WAxYqITyBSv2rEFrkdxGIBEiXCYprebNr/qLRR5obQfrEX
         8apQ==
X-Forwarded-Encrypted: i=1; AL+hErHkYsmp4qcv1C6/ooID9Yab9YpqIUArJ2GSGxHPBv4PANER+h4SIHv/JFuvQ+BVSxACmFNVe1XHROfEPD0d87Do@vger.kernel.org
X-Gm-Message-State: AB4q+uEjzgqVE0AGT8yySM9hZJysEvg+jJpxLjOQ0LupvvuwcB15uUCj
	odH6m4j4ixjGbvDZfDUdZqSGqJ5L9kx18uEF5ALhepwlmkLOkhaR5oohpnJJjFgDMlHUM2XspsB
	vk3jqGhR+8fMqHb4q8+nNpa+CO9g6kT6PtpYBKQIHKFD6HQr4jGZ1M0ej3EdlhqiBYi+HLbyQ
X-Gm-Gg: AZFdTZcs6r3O7H0uJUPSob3iJTLSnRNiLGVxl/qZUN10jRZcX2bRpxiFxIoo9GLXITs
	htTC/KZ7SF2Vt9ORmFGwxS4Lh4Xk9m0xqgYxs/g2LQn5+mQAwxs+nrFsOoWPJ6HrQ5HgOJ0UGjA
	HLPquC5nMxQz4ZiuMd8M/6XYyf2zTd02Nvv5DjwXV2Fx17uZi0KaafANc3QkNQvsrEr7HJ8u+nE
	XQQbNn2Ql/V0mv+1b+7gB7AougNGSRaz6hfOZ4U2qPiiv8eAffj6ZlmxXpAaKDWVIhP3GgctyDO
	GMUt1AKXZMGq0Al1ZftzJNvlVyL38U9qFWlEH0Yvi9oaTFkp7h/Mn3jhY85zwGs3v03qtNcQm97
	q4/LGDlxaQTgryG05VgP7hzA8szknWFa/wU7Zbimipu702Ki8bDMzQg7lPMTmbI5CjU3vgLUSkc
	CtJarNEx4XVoON+AOnupjN
X-Received: by 2002:a17:903:37c6:b0:2f7:51e0:7c87 with SMTP id d9443c01a7336-2f77213b7a8mr26022255ad.7.1798010557767;
        Tue, 22 Dec 2026 23:22:37 -0800 (PST)
X-Received: by 2002:a17:903:37c6:b0:2f7:51e0:7c87 with SMTP id d9443c01a7336-2f77213b7a8mr26022075ad.7.1798010556945;
        Tue, 22 Dec 2026 23:22:36 -0800 (PST)
Received: from hu-apateriy-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f72cf31eaesm61274715ad.17.2026.12.22.23.22.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 23:22:36 -0800 (PST)
From: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 12:52:26 +0530
Subject: [PATCH v5] remoteproc: qcom: Fix coredump segment addresses for
 relocatable firmware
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
Message-Id: <20261223-adsp_ss_dumps_parse-v5-1-f8e0be27349a@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIALJ2K2sC/43OTQrCMBAF4KtI1qYk07/UlfcQKWky0YC1NaNFK
 b27aVcuqrgZeAPzzRsZYfBIbLcZWcDBk++uMeTbDTNnfT0h9zZmBgIKCaLi2lJfE9X20fZU9zo
 Q8sICal25AgFZvOwDOv9c1MMx5rOnexdey5NBztvf3iC55I0SkNsssxWW+44ouT30xXRtm8TBZ
 naAD0qKdQoiBQKVUSpPlXNfqPQPKp1boZNgIReNU1+o7A8qm1tVZaxlsFSmWaGmaXoD3PqQVp4
 BAAA=
To: linux-arm-msm@vger.kernel.org
Cc: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
        Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Sarangdhar Joshi <spjoshi@codeaurora.org>,
        Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        linux-remoteproc@vger.kernel.org
X-Mailer: b4 0.13.0
X-Proofpoint-ORIG-GUID: bVyQUH6IVBSJ6P0zrIBEMVx3npy5Bidj
X-Authority-Analysis: v=2.4 cv=c/0+0h9l c=1 sm=1 tr=0 ts=6b2b76bf cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=KKAkSRfTAAAA:8 a=LpQP-O61AAAA:8
 a=aEhoujyk_5Z3yn9vleYA:9 a=QEXdDO2ut3YA:10 a=324X-CrmTo6CU4MGRt3R:22
 a=cvBusfyB2V15izCimMoJ:22 a=pioyyrs4ZptJ924tMmac:22
X-Proofpoint-GUID: bVyQUH6IVBSJ6P0zrIBEMVx3npy5Bidj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAyNyBTYWx0ZWRfXyK+JvafVLhAs
 eyHg91oqxCxqKuURRhkzTSz97uQm8AZUMjJslxmOmDplTS6eqWHDahqn83uR9Dnz8CYw5hdCLMP
 7MVxANqVCj6SB3zMKdoGe8HJsurVz58=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAyNyBTYWx0ZWRfX4EIcVvE0Ron/
 cKDrNqD/nVUl71iHU/BKJ8rkhPIpy4RdED2iH/oMwibIv3n5wZqax2EkXTl1oCSpk+8iU6dUN5s
 JHinzFM6EQm9/ELGHBxvvTeL31crSHGQgruVA4u0s2xsaD4qlUFWwoDwKFzrg84iJuCoJCTdCjo
 32mw7G8cpyNWXncJcjmy1QA7WUc0fpDK4makJ7jcU1FqtdzqTdAdTVVbGXu4sgJakc1+ku8Ryfk
 ccn669cleYLUczh1EK4b05DPNN137uwQns+fsroavxM31vEl0h3tbsTgk6tbwAwQLhqZfF10xHe
 OQo7ojP21XlEM6VNFyT0KrHscAOReNYYxr1SwvehqufVoI3iNQuFtH8TpADnCVSCFV4hk/pGNIm
 gC9hrgMcsXiWrKBIEgOARK2x/SCfM28td4kuFsK1JuW3f7+nUVPrEoB4ZrvFjC2smvwSXA+yfpB
 qDQ8kNAH4/JPi8E9CZg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_02,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0
 impostorscore=0 spamscore=0 bulkscore=0 adultscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230027

For relocatable Qualcomm firmware images, the loader places the image at
a runtime physical address that may differ from the ELF-linked base.
Coredump segments are registered using ELF-linked addresses. The coredump
framework writes these verbatim into the output ELF p_paddr and p_vaddr
fields.

Debuggers rely on these fields to correlate segment data with symbols for
stack unwinding and variable inspection. With a relocated image the
coredump carries stale link-time addresses, making post-mortem analysis
produce wrong symbol lookups or fail entirely.

Register each coredump segment at its actual runtime physical address.
Update da_to_va() in all affected drivers to match the new segment base.
Apply the same correction to the MSS driver, which open-codes the same
pattern independently. Remove the now-unused mem_reloc and dtb_mem_reloc
state from the affected drivers.

Fixes: dcb57ed43d9e ("remoteproc: qcom: Register segments for core dump")
Fixes: f18b7e914fd2 ("remoteproc: qcom: q6v5-mss: Register segments/dumpfn for coredump")
Reviewed-by: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Signed-off-by: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>
---
To: Bjorn Andersson <andersson@kernel.org>
To: Mathieu Poirier <mathieu.poirier@linaro.org>
To: Sarangdhar Joshi <spjoshi@codeaurora.org>
To: Sibi Sankar <sibi.sankar@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org
Cc: linux-remoteproc@vger.kernel.org
Cc: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Signed-off-by: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>

Changes in v5:
- Remove the now-unused mem_reloc and dtb_mem_reloc state from the affected drivers.(Konrad, sashiko)
- Link to v4: https://lore.kernel.org/r/20261210-adsp_ss_dumps_parse-v4-1-297e8cce78cb@oss.qualcomm.com

Changes in v4:
- Fixed incorrect FROMLIST tag in commit HEAD.(konrad)
- Add Fixes for q6v5-mss driver (sashiko).
- Link to v3: https://lore.kernel.org/r/20261210-adsp_ss_dumps_parse-v3-1-bef12d250bf8@oss.qualcomm.com

Changes in v3:
- Fixed incorrect rebase of the earlier version.
- Link to v2: https://lore.kernel.org/r/20261210-adsp_ss_dumps_parse-v2-1-20e8c88538ff@oss.qualcomm.com

Changes in v2:
- Reword the commit text (Mukesh)
- Add Fixes tag and respective bug commit. (Mukesh)
- Link to v1: https://lore.kernel.org/r/20261209-adsp_ss_dumps_parse-v1-1-b8025d44d9e7@oss.qualcomm.com
---
 drivers/remoteproc/qcom_common.c    | 44 +++++++++++++++++++++++++++++++++----
 drivers/remoteproc/qcom_common.h    |  3 ++-
 drivers/remoteproc/qcom_q6v5_adsp.c |  9 ++++----
 drivers/remoteproc/qcom_q6v5_mss.c  | 23 +++++++++++++++++--
 drivers/remoteproc/qcom_q6v5_pas.c  | 14 +++++-------
 drivers/remoteproc/qcom_q6v5_wcss.c | 16 +++++++++-----
 drivers/remoteproc/qcom_wcnss.c     | 17 +++++++++-----
 7 files changed, 96 insertions(+), 30 deletions(-)

diff --git a/drivers/remoteproc/qcom_common.c b/drivers/remoteproc/qcom_common.c
index 5294e327f158..eb387b9a808e 100644
--- a/drivers/remoteproc/qcom_common.c
+++ b/drivers/remoteproc/qcom_common.c
@@ -287,17 +287,32 @@ EXPORT_SYMBOL_GPL(qcom_remove_glink_subdev);
  * qcom_register_dump_segments() - register segments for coredump
  * @rproc:	remoteproc handle
  * @fw:		firmware header
+ * @mem_phys:	physical base address of the firmware memory region
  *
- * Register all segments of the ELF in the remoteproc coredump segment list
+ * Register all loadable ELF segments in the remoteproc coredump list.
+ *
+ * For relocatable images the ELF p_paddr values are link-time placeholders
+ * that only carry meaning relative to each other; the firmware is placed at
+ * mem_phys and each segment's actual physical address is computed as
+ * mem_phys + (p_paddr - min_p_paddr).  Using the linked addresses directly
+ * would produce a coredump ELF whose p_paddr/p_vaddr fields do not match the
+ * runtime layout, causing debuggers to map symbols at wrong addresses.
+ *
+ * For non-relocatable images mem_phys equals the ELF base, so p_paddr is
+ * already the runtime address and no adjustment is needed.
  *
  * Return: 0 on success, negative errno on failure.
  */
 int qcom_register_dump_segments(struct rproc *rproc,
-				const struct firmware *fw)
+				const struct firmware *fw,
+				phys_addr_t mem_phys)
 {
 	const struct elf32_phdr *phdrs;
 	const struct elf32_phdr *phdr;
 	const struct elf32_hdr *ehdr;
+	phys_addr_t min_addr = PHYS_ADDR_MAX;
+	bool relocatable = false;
+	phys_addr_t da;
 	int ret;
 	int i;
 
@@ -316,8 +331,29 @@ int qcom_register_dump_segments(struct rproc *rproc,
 		if (!phdr->p_memsz)
 			continue;
 
-		ret = rproc_coredump_add_segment(rproc, phdr->p_paddr,
-						 phdr->p_memsz);
+		if (phdr->p_flags & QCOM_MDT_RELOCATABLE)
+			relocatable = true;
+
+		if (phdr->p_paddr < min_addr)
+			min_addr = phdr->p_paddr;
+	}
+
+	for (i = 0; i < ehdr->e_phnum; i++) {
+		phdr = &phdrs[i];
+
+		if (phdr->p_type != PT_LOAD)
+			continue;
+
+		if ((phdr->p_flags & QCOM_MDT_TYPE_MASK) == QCOM_MDT_TYPE_HASH)
+			continue;
+
+		if (!phdr->p_memsz)
+			continue;
+
+		da = relocatable ? mem_phys + (phdr->p_paddr - min_addr)
+				 : phdr->p_paddr;
+
+		ret = rproc_coredump_add_segment(rproc, da, phdr->p_memsz);
 		if (ret)
 			return ret;
 	}
diff --git a/drivers/remoteproc/qcom_common.h b/drivers/remoteproc/qcom_common.h
index b0e7e336d363..7ba1e3fe1315 100644
--- a/drivers/remoteproc/qcom_common.h
+++ b/drivers/remoteproc/qcom_common.h
@@ -50,7 +50,8 @@ void qcom_add_glink_subdev(struct rproc *rproc, struct qcom_rproc_glink *glink,
 			   const char *ssr_name);
 void qcom_remove_glink_subdev(struct rproc *rproc, struct qcom_rproc_glink *glink);
 
-int qcom_register_dump_segments(struct rproc *rproc, const struct firmware *fw);
+int qcom_register_dump_segments(struct rproc *rproc, const struct firmware *fw,
+				phys_addr_t mem_phys);
 
 void qcom_add_smd_subdev(struct rproc *rproc, struct qcom_rproc_subdev *smd);
 void qcom_remove_smd_subdev(struct rproc *rproc, struct qcom_rproc_subdev *smd);
diff --git a/drivers/remoteproc/qcom_q6v5_adsp.c b/drivers/remoteproc/qcom_q6v5_adsp.c
index 23fabf4ce84d..95549d415bde 100644
--- a/drivers/remoteproc/qcom_q6v5_adsp.c
+++ b/drivers/remoteproc/qcom_q6v5_adsp.c
@@ -105,7 +105,6 @@ struct qcom_adsp {
 
 	phys_addr_t mem_phys;
 	unsigned long iova;
-	phys_addr_t mem_reloc;
 	void __iomem *mem_region;
 	size_t mem_size;
 	bool has_iommu;
@@ -320,7 +319,7 @@ static int adsp_load(struct rproc *rproc, const struct firmware *fw)
 
 	ret = qcom_mdt_load_no_init(adsp->dev, fw, rproc->firmware,
 				    (__force void *)adsp->mem_region, adsp->mem_phys,
-				    adsp->mem_size, &adsp->mem_reloc);
+				    adsp->mem_size, NULL);
 	if (ret)
 		return ret;
 
@@ -488,7 +487,7 @@ static void *adsp_da_to_va(struct rproc *rproc, u64 da, size_t len, bool *is_iom
 	struct qcom_adsp *adsp = rproc->priv;
 	int offset;
 
-	offset = da - adsp->mem_reloc;
+	offset = da - adsp->mem_phys;
 	if (offset < 0 || offset + len > adsp->mem_size)
 		return NULL;
 
@@ -500,7 +499,7 @@ static int adsp_parse_firmware(struct rproc *rproc, const struct firmware *fw)
 	struct qcom_adsp *adsp = rproc->priv;
 	int ret;
 
-	ret = qcom_register_dump_segments(rproc, fw);
+	ret = qcom_register_dump_segments(rproc, fw, adsp->mem_phys);
 	if (ret) {
 		dev_err(&rproc->dev, "Error in registering dump segments\n");
 		return ret;
@@ -634,7 +633,7 @@ static int adsp_alloc_memory_region(struct qcom_adsp *adsp)
 		return ret;
 	}
 
-	adsp->mem_phys = adsp->mem_reloc = res.start;
+	adsp->mem_phys = res.start;
 	adsp->mem_size = resource_size(&res);
 	adsp->mem_region = devm_ioremap_resource_wc(adsp->dev, &res);
 	if (IS_ERR(adsp->mem_region)) {
diff --git a/drivers/remoteproc/qcom_q6v5_mss.c b/drivers/remoteproc/qcom_q6v5_mss.c
index dd052a62b858..2e2d35817bbe 100644
--- a/drivers/remoteproc/qcom_q6v5_mss.c
+++ b/drivers/remoteproc/qcom_q6v5_mss.c
@@ -1633,7 +1633,7 @@ static void qcom_q6v5_dump_segment(struct rproc *rproc,
 {
 	int ret = 0;
 	struct q6v5 *qproc = rproc->priv;
-	int offset = segment->da - qproc->mpss_reloc;
+	int offset = segment->da - qproc->mpss_phys;
 	void *ptr = NULL;
 
 	/* Unlock mba before copying segments */
@@ -1737,6 +1737,9 @@ static int qcom_q6v5_register_dump_segments(struct rproc *rproc,
 	const struct elf32_phdr *phdr;
 	const struct elf32_hdr *ehdr;
 	struct q6v5 *qproc = rproc->priv;
+	phys_addr_t min_addr = PHYS_ADDR_MAX;
+	bool relocatable = false;
+	phys_addr_t da;
 	unsigned long i;
 	int ret;
 
@@ -1759,7 +1762,23 @@ static int qcom_q6v5_register_dump_segments(struct rproc *rproc,
 		if (!q6v5_phdr_valid(phdr))
 			continue;
 
-		ret = rproc_coredump_add_custom_segment(rproc, phdr->p_paddr,
+		if (phdr->p_flags & QCOM_MDT_RELOCATABLE)
+			relocatable = true;
+
+		if (phdr->p_paddr < min_addr)
+			min_addr = phdr->p_paddr;
+	}
+
+	for (i = 0; i < ehdr->e_phnum; i++) {
+		phdr = &phdrs[i];
+
+		if (!q6v5_phdr_valid(phdr))
+			continue;
+
+		da = relocatable ? qproc->mpss_phys + (phdr->p_paddr - min_addr)
+				 : phdr->p_paddr;
+
+		ret = rproc_coredump_add_custom_segment(rproc, da,
 							phdr->p_memsz,
 							qcom_q6v5_dump_segment,
 							NULL);
diff --git a/drivers/remoteproc/qcom_q6v5_pas.c b/drivers/remoteproc/qcom_q6v5_pas.c
index ff2483529d73..982995db8176 100644
--- a/drivers/remoteproc/qcom_q6v5_pas.c
+++ b/drivers/remoteproc/qcom_q6v5_pas.c
@@ -119,8 +119,6 @@ struct qcom_pas {
 
 	phys_addr_t mem_phys;
 	phys_addr_t dtb_mem_phys;
-	phys_addr_t mem_reloc;
-	phys_addr_t dtb_mem_reloc;
 	phys_addr_t region_assign_phys[MAX_ASSIGN_COUNT];
 
 	void __iomem *mem_region;
@@ -278,7 +276,7 @@ static int qcom_pas_load(struct rproc *rproc, const struct firmware *fw)
 		}
 
 		ret = qcom_mdt_pas_load(pas->dtb_pas_ctx, pas->dtb_firmware,
-					pas->dtb_firmware_name, &pas->dtb_mem_reloc);
+					pas->dtb_firmware_name, NULL);
 		if (ret) {
 			qcom_pas_metadata_release(pas->dtb_pas_ctx);
 			release_firmware(pas->dtb_firmware);
@@ -352,7 +350,7 @@ static int qcom_pas_start(struct rproc *rproc)
 	}
 
 	ret = qcom_mdt_pas_load(pas->pas_ctx, pas->firmware, rproc->firmware,
-				&pas->mem_reloc);
+				NULL);
 	if (ret)
 		goto release_pas_metadata;
 
@@ -475,7 +473,7 @@ static void *qcom_pas_da_to_va(struct rproc *rproc, u64 da, size_t len, bool *is
 	struct qcom_pas *pas = rproc->priv;
 	int offset;
 
-	offset = da - pas->mem_reloc;
+	offset = da - pas->mem_phys;
 	if (offset < 0 || offset + len > pas->mem_size)
 		return NULL;
 
@@ -494,7 +492,7 @@ static int qcom_pas_parse_firmware(struct rproc *rproc, const struct firmware *f
 	size_t table_sz;
 	int ret;
 
-	ret = qcom_register_dump_segments(rproc, fw);
+	ret = qcom_register_dump_segments(rproc, fw, pas->mem_phys);
 	if (ret) {
 		dev_err(pas->dev, "Error in registering dump segments\n");
 		return ret;
@@ -744,7 +742,7 @@ static int qcom_pas_alloc_memory_region(struct qcom_pas *pas)
 		return ret;
 	}
 
-	pas->mem_phys = pas->mem_reloc = res.start;
+	pas->mem_phys = res.start;
 	pas->mem_size = resource_size(&res);
 
 	pas->pas_ctx = devm_qcom_pas_context_alloc(pas->dev, pas->pas_id,
@@ -762,7 +760,7 @@ static int qcom_pas_alloc_memory_region(struct qcom_pas *pas)
 		return ret;
 	}
 
-	pas->dtb_mem_phys = pas->dtb_mem_reloc = res.start;
+	pas->dtb_mem_phys = res.start;
 	pas->dtb_mem_size = resource_size(&res);
 
 	pas->dtb_pas_ctx = devm_qcom_pas_context_alloc(pas->dev, pas->dtb_pas_id,
diff --git a/drivers/remoteproc/qcom_q6v5_wcss.c b/drivers/remoteproc/qcom_q6v5_wcss.c
index b391724cfd08..521a773857fd 100644
--- a/drivers/remoteproc/qcom_q6v5_wcss.c
+++ b/drivers/remoteproc/qcom_q6v5_wcss.c
@@ -137,7 +137,6 @@ struct q6v5_wcss {
 	struct qcom_q6v5 q6v5;
 
 	phys_addr_t mem_phys;
-	phys_addr_t mem_reloc;
 	void *mem_region;
 	size_t mem_size;
 
@@ -742,7 +741,7 @@ static void *q6v5_wcss_da_to_va(struct rproc *rproc, u64 da, size_t len, bool *i
 	struct q6v5_wcss *wcss = rproc->priv;
 	int offset;
 
-	offset = da - wcss->mem_reloc;
+	offset = da - wcss->mem_phys;
 	if (offset < 0 || offset + len > wcss->mem_size)
 		return NULL;
 
@@ -756,7 +755,7 @@ static int q6v5_wcss_load(struct rproc *rproc, const struct firmware *fw)
 
 	ret = qcom_mdt_load_no_init(wcss->dev, fw, rproc->firmware,
 				    wcss->mem_region, wcss->mem_phys,
-				    wcss->mem_size, &wcss->mem_reloc);
+				    wcss->mem_size, NULL);
 	if (ret)
 		return ret;
 
@@ -773,13 +772,21 @@ static const struct rproc_ops q6v5_wcss_ipq8074_ops = {
 	.get_boot_addr = rproc_elf_get_boot_addr,
 };
 
+static int q6v5_wcss_register_dump_segments(struct rproc *rproc,
+					    const struct firmware *fw)
+{
+	struct q6v5_wcss *wcss = rproc->priv;
+
+	return qcom_register_dump_segments(rproc, fw, wcss->mem_phys);
+}
+
 static const struct rproc_ops q6v5_wcss_qcs404_ops = {
 	.start = q6v5_qcs404_wcss_start,
 	.stop = q6v5_wcss_stop,
 	.da_to_va = q6v5_wcss_da_to_va,
 	.load = q6v5_wcss_load,
 	.get_boot_addr = rproc_elf_get_boot_addr,
-	.parse_fw = qcom_register_dump_segments,
+	.parse_fw = q6v5_wcss_register_dump_segments,
 };
 
 static int q6v5_wcss_init_reset(struct q6v5_wcss *wcss,
@@ -874,7 +881,6 @@ static int q6v5_alloc_memory_region(struct q6v5_wcss *wcss)
 	}
 
 	wcss->mem_phys = res.start;
-	wcss->mem_reloc = res.start;
 	wcss->mem_size = resource_size(&res);
 	wcss->mem_region = devm_ioremap_resource_wc(dev, &res);
 	if (IS_ERR(wcss->mem_region)) {
diff --git a/drivers/remoteproc/qcom_wcnss.c b/drivers/remoteproc/qcom_wcnss.c
index 02f38fe29f20..810f520afb71 100644
--- a/drivers/remoteproc/qcom_wcnss.c
+++ b/drivers/remoteproc/qcom_wcnss.c
@@ -93,7 +93,6 @@ struct qcom_wcnss {
 	struct completion stop_done;
 
 	phys_addr_t mem_phys;
-	phys_addr_t mem_reloc;
 	void __iomem *mem_region;
 	size_t mem_size;
 
@@ -159,7 +158,7 @@ static int wcnss_load(struct rproc *rproc, const struct firmware *fw)
 
 	ret = qcom_mdt_load(wcnss->dev, fw, rproc->firmware, WCNSS_PAS_ID,
 			    (__force void *)wcnss->mem_region, wcnss->mem_phys,
-			    wcnss->mem_size, &wcnss->mem_reloc);
+			    wcnss->mem_size, NULL);
 	if (ret)
 		return ret;
 
@@ -323,18 +322,26 @@ static void *wcnss_da_to_va(struct rproc *rproc, u64 da, size_t len, bool *is_io
 	struct qcom_wcnss *wcnss = rproc->priv;
 	int offset;
 
-	offset = da - wcnss->mem_reloc;
+	offset = da - wcnss->mem_phys;
 	if (offset < 0 || offset + len > wcnss->mem_size)
 		return NULL;
 
 	return (__force void *)wcnss->mem_region + offset;
 }
 
+static int wcnss_register_dump_segments(struct rproc *rproc,
+					const struct firmware *fw)
+{
+	struct qcom_wcnss *wcnss = rproc->priv;
+
+	return qcom_register_dump_segments(rproc, fw, wcnss->mem_phys);
+}
+
 static const struct rproc_ops wcnss_ops = {
 	.start = wcnss_start,
 	.stop = wcnss_stop,
 	.da_to_va = wcnss_da_to_va,
-	.parse_fw = qcom_register_dump_segments,
+	.parse_fw = wcnss_register_dump_segments,
 	.load = wcnss_load,
 };
 
@@ -538,7 +545,7 @@ static int wcnss_alloc_memory_region(struct qcom_wcnss *wcnss)
 		return ret;
 	}
 
-	wcnss->mem_phys = wcnss->mem_reloc = res.start;
+	wcnss->mem_phys = res.start;
 	wcnss->mem_size = resource_size(&res);
 	wcnss->mem_region = devm_ioremap_wc(wcnss->dev, wcnss->mem_phys, wcnss->mem_size);
 	if (IS_ERR(wcnss->mem_region)) {

---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261209-adsp_ss_dumps_parse-6d2eaa9f6e2e

Best regards,
-- 
Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>

