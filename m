Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796896955;
	b=Qs6FLa3aAWIzoPKtxU9oTLhMkl1yRVyrY4COJWOmOrNTz9LMT69sBHaaGEUS6ZFpoTH8
	 ubmTpA3vTSEANkfU3vsBa1I+1O6gfwVF56lAuSBrJiT6C2j55um+bkBc6T7JWRmrMGnWu
	 FkBUZ361W4ionZMcXFDiQm5A988QDTOnuzWa4GYu+v9kXOyw2CWeQqzMh5LhmnRJTjE8T
	 207GkFUKTizD4SivVvw9c99WPVyZUvQnIO00iVRzJqXuMjYi0T2AjSeYcrM9PRxl8H/Xm
	 +YcNyaTZXmqDgKCMFxydmJ05iAAmQcMH6OAQKxdHJfTHO6/RlqgygEkBl4561bgLUAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796896955;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=iqJFSpf7EEIsAZLziIRBwsRjNx3b7CEOYV5fxL/rKos=;
	b=je/D4/479jSPCXD5oRvJ1TXAyqspMWyFeTyZ3RsF3ORoxytuFf3XuqFgf71X7WMteA9z
	 btkK3QNSP7S4uTp+mvY4gwFmUEpTL5eQ7v87llEiKHN1SVbOFRmpff+xUw2FmHq5rhTIO
	 I5kvN7j4x7jTkcEBSut/TX28SkZjRp98vQxykCKDN3lwZXGsiRvXcik582AbzYO6dO9VO
	 ofHKTiUL/zVf8BM4Og2d2YQYfAAClLYG3Pkl59NOlzvhzp+kZgsiWIkwL4DpWKrYUVZmx
	 kx+r+oyG5EdKwL6zfeLghtqS7qpYCq4u9IPBoRgWi5jSyUAcg6JusFBVvUivzni04dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JjUspMr9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="j9Sy+/dO";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D94CD606C25A
	for <linux-remoteproc@vger.kernel.org>; Thu, 10 Dec 2026 10:02:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D94CD606C25A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JjUspMr9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j9Sy+/dO
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA6sW1I3135487
	for <linux-remoteproc@vger.kernel.org>; Thu, 10 Dec 2026 10:02:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=iqJFSpf7EEIsAZLziIRBws
	RjNx3b7CEOYV5fxL/rKos=; b=JjUspMr9qSpIFGVqit/oqMz/bv774h39vKEBLU
	098E8x0tgVgY6TM/RSbULt3psBi8g/YMU3N2Djy89mLMB76Hbwcp8u8u9coijEV1
	6m+cQOCUSpdNP5A0ir6q7Z4kXMqeNHR9zKJmhZXhxPSnD2exB+VrQOOoXJhX1AE3
	tzHu+WXB5dCeKTPFhAKZ1d499P3KZmHxUYHdFupUSc4+LsUDkUJ4WCAvXJbhIlPl
	/6P8jmYg/Z3W2n7Pda1L4nmA45rI3Ay/HnAHAEt7+rjpMFlUjy8JeiVyXQPiA2QC
	5pRVia0fPF7HW/I9pH96t/dtb/IOaDhSgSTSqfK2oOPGQadg==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfb523m9q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Thu, 10 Dec 2026 10:02:22 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f0e3ffabe0so28668445ad.0
        for <linux-remoteproc@vger.kernel.org>; Thu, 10 Dec 2026 02:02:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796896942; x=1797501742; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=iqJFSpf7EEIsAZLziIRBwsRjNx3b7CEOYV5fxL/rKos=;
        b=j9Sy+/dODphmKI4hcy7UVHwhRp2oCjfDraEtH3AGZFU1iSXgrVt+aSGEwr9XWnZ2n0
         9GzGtdNTXLvJjKQeTe/iBW/p294+QsfxHHhVh59diEOfyGho4zry7VSoquZH28HTCZnF
         Vf6ZDdjsNSgWQ1lGPinFeVAqKauG8YMIDUnhN+OLsK7/kFnRVaCSa/5hqThG0ZTB9GZD
         Zc+1flI6D2wt+hd9b3zYZRBAJyNTsJ+snebtvPkN+lb+XnpeGIOpSS8nHpgmyd98YycC
         eXWK1ecBDFm1TykAIGKFQnhsutln/gf+fea24NXMPjNa1N1QZi2L5ycfw4gSpMPMVkep
         jEpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796896942; x=1797501742;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=iqJFSpf7EEIsAZLziIRBwsRjNx3b7CEOYV5fxL/rKos=;
        b=s9jjlzkVr01Bo1oRkwk1HS8o1zcLFMye9OFrVHeodalJNnEnInbgFp4ASfahHJ93zn
         luRPqwaCXQMGxur+2bPrr4PPNTCf/ZWvtWWTmudj+RCeVy7OuyZUsMpS8qelv6E98/RX
         o2LjpvO7h+tC3bC3a8QteENw1M+utbtq2a/3TjFrdaEYZUcxuTockFS+fekdbVWHRXzr
         gXNzG9fpm4TOGX54Xl3K3auB3dKaJqEST19r2ayVfT63eZTRus+3aAJqySun5zfEdhnf
         Q+zoUTalrJwhdRzamFMg/d87hocpTl3XzaK10gkpl530jyZFFPZS/9HT4cXcft+Ss0wd
         BNNQ==
X-Forwarded-Encrypted: i=1; AL+hErFUuEV0rmAoEK8hTQtDy/uRXRs+oPRXQENvbzxClObeBaNJXYPnJEoRHwx+cAXAVhS2UL2V18zb+U82UcDnjbkb@vger.kernel.org
X-Gm-Message-State: AB4q+uHasxUAgLPhw3/kYP53KoxD3QnzlVknMKPSl08aCSWyQ0uA8SP1
	JxjN5vfj9iQ6EGEMqWBAT6/dS5lA13O3S+53kBChakH5K2s5tAZAK10+qlAOe8h4aHTChg8Ylcq
	E4bhzVkMkJxreRUnkemeOamtyvauIxuGFjLRcamYEsTk/Yfx0K/g8bdH/L7oK3wUUdttCGM7n
X-Gm-Gg: AZFdTZee8MX4GFW1ifKBQEvzprSfPbZSLNg4SPHaIXLUFB/dinBMqJf6mE2Fgrl9o05
	Wcl5gt+VgJn4/o5TEiTZkx8ZEV3uJ1GKN/goLwlN7nX8WI+HIXnMUV5x7YumM6Q9UT1J0hrwE0l
	m/wXBKKeE8w9OgTb85jWJM+sTg8FUg/+0vaWD0Eu0d6QyWJZLRqeuITDLvlY6GkONKcHRA97hf5
	jazHGeFo4Viq6pghPueLyY00qu6ioMS9yP7I+A7AipJSRu5GFQNP7hGQI0d9FbvQBK1H9qAs53S
	4GeiE5/SPuGW0ChGgdoUgJifgii1dM+pibDh/YRExihnu0DwaS+TVEzrsv+FPQ53I85jzG8vQRH
	ONqQY9pFPyHj5GikaxP4SaIwQOz8exAeRnY5/ADmT09YWh1L7tKV1AsWsDIaq34lMQ94mHQaYKO
	Xc2IuRj58QVg==
X-Received: by 2002:a17:903:468c:b0:2ed:edf:4e7b with SMTP id d9443c01a7336-2f42c5565b6mr59085485ad.38.1796896941530;
        Thu, 10 Dec 2026 02:02:21 -0800 (PST)
X-Received: by 2002:a17:903:468c:b0:2ed:edf:4e7b with SMTP id d9443c01a7336-2f42c5565b6mr59084905ad.38.1796896940893;
        Thu, 10 Dec 2026 02:02:20 -0800 (PST)
Received: from hu-apateriy-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1747951fasm3361220a12.7.2026.12.10.02.02.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:02:20 -0800 (PST)
From: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 15:32:15 +0530
Subject: [PATCH v2] FROMLIST: remoteproc: qcom: Fix coredump segment
 addresses for relocatable firmware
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
Message-Id: <20261210-adsp_ss_dumps_parse-v2-1-20e8c88538ff@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAKZ4GmsC/32NUQ6CMBBEr0L22xK6QRS/uIchTaWLNBFau9JoS
 O9u5QD+TPImmTcbMAVLDJdig0DRsnVLBjwUMEx6uZOwJjNghY3EqhXasFfMyqyzZ+V1YBKNQdK
 6HRtCgrz0gUb73q3XPvNk+eXCZz+J8tf+90UppLidKzyaujYtnTrHXD5X/RjcPJc5oE8pfQE62
 xBBvQAAAA==
To: Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
        Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>
X-Mailer: b4 0.13.0
X-Proofpoint-GUID: zYoDSSsgeMJ0K2oDvCqDI8xkSa46tOO4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAzOSBTYWx0ZWRfX1qLGuJvJSgeN
 vHYWS+u0FQVp0taT4BHF8+4wtkpjYsSggAGRTK4LxUbTf9mBLc922hHVu28g0oOrajLOAAXD5RE
 qRBwskURR1JEq3Z0AINlgL32Bu5XqhyqUaiNfntfcvOrtmAHHSrCysm40TEbH/yAhBiBepEySWb
 iA3HPsQtlLkr8bTqXYTosDXCDuXmSwxmZyZGB99rMb5+xx8fnYI5Lx2KD4RNphZAmF9XkkM/7tg
 urIg5yAJcSBukgAA61HsU8FBfxzcWxbUFo/CH/TX8Fw9K2jbjRMHglDTUDRwWLnMLBggMM+Jbup
 JUM1II8qOoSTZIt0e4YU8BXxXUQ6l6eRWEWEiHiA6rcHKWVEPb3HIFCPZA89hj57WeaJGU7FJde
 6buT0SKtKi8o9/Cc0lEE+QMgLBzl72UKNa+95hj68JE5Xof/qHAeJF/F+NKl7e7ix1cQcJFO2oo
 u4kFSQRuWnt8umq4ydQ==
X-Proofpoint-ORIG-GUID: zYoDSSsgeMJ0K2oDvCqDI8xkSa46tOO4
X-Authority-Analysis: v=2.4 cv=GZSCDgXL c=1 sm=1 tr=0 ts=6b1a78ae cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=BVzSwJXnUA1uiihHsbYA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAzOSBTYWx0ZWRfX7li+DWjulwSo
 D/GDSmfQD+CpK/Gmm1wzEjKPrYyGpJE8E+FwF4cWbxsobRhM0t8oD7Z/b6vrTq0tylYAeveWRPf
 hq5QlCn7NW8IeEDCOCPbufM9sSIanHo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 malwarescore=0 spamscore=0
 clxscore=1015 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100039

For relocatable Qualcomm firmware images, the loader places the image at
a runtime physical address that may differ from the ELF-linked base.
Coredump segments are registered using ELF-linked addresses, which the
coredump framework writes verbatim into the output ELF's p_paddr and
p_vaddr fields.

Debuggers rely on these fields to correlate segment data with symbols for
stack unwinding and variable inspection. With a relocated image the
coredump carries stale link-time addresses, making post-mortem analysis
produce wrong symbol lookups or fail entirely.

Register each coredump segment at its actual runtime physical address.
Update da_to_va() in all affected drivers to match the new segment base.
Apply the same correction to the MSS driver, which open-codes the same
pattern independently.

Fixes: dcb57ed43d9e ("remoteproc: qcom: Register segments for core dump")
Signed-off-by: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>
---
Changes in v2:
- Reword the commit text (Mukesh)
- Add Fixes tag and respective bug commit. (Mukesh)
- Link to v1: https://lore.kernel.org/r/20261209-adsp_ss_dumps_parse-v1-1-b8025d44d9e7@oss.qualcomm.com
---
 drivers/remoteproc/qcom_common.c    | 44 +++++++++++++++++++++++++++++++++----
 drivers/remoteproc/qcom_common.h    |  3 ++-
 drivers/remoteproc/qcom_q6v5_adsp.c |  4 ++--
 drivers/remoteproc/qcom_q6v5_mss.c  | 23 +++++++++++++++++--
 drivers/remoteproc/qcom_q6v5_pas.c  |  4 ++--
 drivers/remoteproc/qcom_q6v5_wcss.c | 12 ++++++++--
 drivers/remoteproc/qcom_wcnss.c     | 12 ++++++++--
 7 files changed, 87 insertions(+), 15 deletions(-)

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
index 23fabf4ce84d..29d7bf0ef61e 100644
--- a/drivers/remoteproc/qcom_q6v5_adsp.c
+++ b/drivers/remoteproc/qcom_q6v5_adsp.c
@@ -488,7 +488,7 @@ static void *adsp_da_to_va(struct rproc *rproc, u64 da, size_t len, bool *is_iom
 	struct qcom_adsp *adsp = rproc->priv;
 	int offset;
 
-	offset = da - adsp->mem_reloc;
+	offset = da - adsp->mem_phys;
 	if (offset < 0 || offset + len > adsp->mem_size)
 		return NULL;
 
@@ -500,7 +500,7 @@ static int adsp_parse_firmware(struct rproc *rproc, const struct firmware *fw)
 	struct qcom_adsp *adsp = rproc->priv;
 	int ret;
 
-	ret = qcom_register_dump_segments(rproc, fw);
+	ret = qcom_register_dump_segments(rproc, fw, adsp->mem_phys);
 	if (ret) {
 		dev_err(&rproc->dev, "Error in registering dump segments\n");
 		return ret;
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
index ff2483529d73..8a7bbb051939 100644
--- a/drivers/remoteproc/qcom_q6v5_pas.c
+++ b/drivers/remoteproc/qcom_q6v5_pas.c
@@ -475,7 +475,7 @@ static void *qcom_pas_da_to_va(struct rproc *rproc, u64 da, size_t len, bool *is
 	struct qcom_pas *pas = rproc->priv;
 	int offset;
 
-	offset = da - pas->mem_reloc;
+	offset = da - pas->mem_phys;
 	if (offset < 0 || offset + len > pas->mem_size)
 		return NULL;
 
@@ -494,7 +494,7 @@ static int qcom_pas_parse_firmware(struct rproc *rproc, const struct firmware *f
 	size_t table_sz;
 	int ret;
 
-	ret = qcom_register_dump_segments(rproc, fw);
+	ret = qcom_register_dump_segments(rproc, fw, pas->mem_phys);
 	if (ret) {
 		dev_err(pas->dev, "Error in registering dump segments\n");
 		return ret;
diff --git a/drivers/remoteproc/qcom_q6v5_wcss.c b/drivers/remoteproc/qcom_q6v5_wcss.c
index b391724cfd08..5a5c6cb31e69 100644
--- a/drivers/remoteproc/qcom_q6v5_wcss.c
+++ b/drivers/remoteproc/qcom_q6v5_wcss.c
@@ -742,7 +742,7 @@ static void *q6v5_wcss_da_to_va(struct rproc *rproc, u64 da, size_t len, bool *i
 	struct q6v5_wcss *wcss = rproc->priv;
 	int offset;
 
-	offset = da - wcss->mem_reloc;
+	offset = da - wcss->mem_phys;
 	if (offset < 0 || offset + len > wcss->mem_size)
 		return NULL;
 
@@ -773,13 +773,21 @@ static const struct rproc_ops q6v5_wcss_ipq8074_ops = {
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
diff --git a/drivers/remoteproc/qcom_wcnss.c b/drivers/remoteproc/qcom_wcnss.c
index 02f38fe29f20..e826a90f4b1f 100644
--- a/drivers/remoteproc/qcom_wcnss.c
+++ b/drivers/remoteproc/qcom_wcnss.c
@@ -323,18 +323,26 @@ static void *wcnss_da_to_va(struct rproc *rproc, u64 da, size_t len, bool *is_io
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
 

---
base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
change-id: 20261209-adsp_ss_dumps_parse-6d2eaa9f6e2e

Best regards,
-- 
Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>

