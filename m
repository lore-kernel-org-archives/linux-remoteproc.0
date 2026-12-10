Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796900316;
	b=x1EdOBY6JloEc03ZIQ96O8v86ieVKVeFoiZGajLnGs5hiNCYN7t9gHxn1Liz3ZtLbktD
	 BQmxXCEntUewhHKc+MJuvu33IRKj4saqp70yzoGsDMniPyo/6pfjY7aHfEAcZIA6AWrmm
	 8MquTpW385B+1Vv1Hk3zNpqHpTXGKda5lnemMJvhkGX5J2FWE5hfR5f1lm+kc7DM+sVkz
	 amZpDaCOUdfitYpi2PpxJJNbQL+9b3/MHYL3EMD/s5NuH0lYAGUTsLOqdkJxHVHJLxVv/
	 dLTbW4foK46vL47pPcE30J0EIU+nOkhnNwrQFFstARYpMrmIWdFYORT0flYfZZ1xHGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900316;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:To:Cc:X-Mailer:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=iOFzo7tcJUFB6kbx2kO+Rcv291DT/f9AH9FtwpjPJMI=;
	b=5k9FL/vxE0qqj4fnx8Q3mzvhsNlvZilJ1oYprN/+5QWjpbsM+AsROPLzXrpyinJeOjwu
	 5vCjjVQ9rsYikGGPOmZQjxg43aW/lmlDf0Ss0dfa26AgNvet6Z04RO9eQ9RA2whqcA9f7
	 47LSBPQPidUW4biylawYcBnI+fRgafAaPjaGhBPheAC4ZYsaflReJsWnk5yStVVAvurjx
	 kTfsyb61SBfYRA8j+PbiNikJkKuNzVzkcWMt4NBvdj4z8+XvHDno6OIDtXdrbpALvHD7K
	 GJS+5EUds82rA/uzTlbJ3GBkdD0+7zVJKftaDy3Nz+d8JaRPCpbDtfM0syIWkk4kGJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jrml1m8M;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G9Tz+I1J;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BF48606A31D
	for <linux-remoteproc@vger.kernel.org>; Thu, 10 Dec 2026 10:58:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BF48606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jrml1m8M;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G9Tz+I1J
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7OQf63749601
	for <linux-remoteproc@vger.kernel.org>; Thu, 10 Dec 2026 10:58:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=iOFzo7tcJUFB6kbx2kO+Rc
	v291DT/f9AH9FtwpjPJMI=; b=jrml1m8MISF9OMiGS3uN3CdzvoLC3qQ1Ncyiu2
	4wC9+9Xi6GhruoJ6gzVV4n3XYu8MyfmFUzmnSJqte7fTVYKuSZiyjWrPDROI4oVl
	S2AFn6kVdRJaWdB4YyEkmI85z0kpcz2jpWiJweKZZd2Nv6unENwYjCrsmPuYBvsb
	VkxtXUFGWZ8UTDkBYktX9bi1fbg6fGnAwix3DS57ndeF9XW1Ht7cfESkG6szm9jq
	rreIiU/7CH6zzXnJVrhl5RCgTCtcH7zSfDX+H7kSGUBBV9kwKXzU+l2D2sFnNV59
	pNR7BCC5Cx0JRGUSDX3Yw09MWcYzgXA+Vkj2WN2LtbYH4O/A==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqnpgsxs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Thu, 10 Dec 2026 10:58:35 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-ce14038fce3so1355829a12.3
        for <linux-remoteproc@vger.kernel.org>; Thu, 10 Dec 2026 02:58:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796900314; x=1797505114; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=iOFzo7tcJUFB6kbx2kO+Rcv291DT/f9AH9FtwpjPJMI=;
        b=G9Tz+I1JLBKAC910DoeIclWuF0Pdp72gcKkpK+cuddrJBNF1I9XziXV91aeMmy0CJt
         UpoeSSKvy0Lw1kPMcEB3KKY5XDtLOm2y5SwlJO6JJWTYzuoctnpc7i1VCmVG8ObVivSJ
         0fIBARaQZZey9pmqoU4zjLdID5R4Nm1/RFVuZ7VMcmgXzhRC+kAi7K0u/GyVZTPtMM0f
         9GeDH/2Hfl0JPL8OvfN0ISWunRP6AuTYTxrXfajdyeqIEiLhl6YgY2I12mx3JrMd45zn
         T6IE9AYlYfFN/0Ng/DtGgEGMaxuNKFjfu4jf6fueSWCZbw7JRmhT37YcpqM0UCaaJKd+
         8Ddw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796900314; x=1797505114;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=iOFzo7tcJUFB6kbx2kO+Rcv291DT/f9AH9FtwpjPJMI=;
        b=A/Shuz5ZmmG+uLbKmJbja3oDmkk1vrrebBUgbpzpGje0CJBhxanMlPcxuC5Sp733tk
         u6H0T4IZjzXjubdCIJX6ghFy+VmqIcFYVkTjGFEfKtX7gn866nVktQQ2y7hBZd1xyEQS
         8SiBb56MJeyqaDKlWuckeoAVJyLBc6au1dSCn2bLyOm2Gbqmf5ZyMUwAfYbzOcxVyeKs
         6zMN0ga50N3Me/Z2iSQIXBMp4owyb5WSPyQzA+rV/95XoopnGmgJKsTPtA1W+vdPOBcJ
         cieUripraRMIxkzvu73wVZgSdwTaJdzeGQioXGQZpA24q7SxQ+iE1S384mXXuy0tYs/W
         ynpQ==
X-Forwarded-Encrypted: i=1; AL+hErFnU85itJIHURSBZlA6cZdsZc9cA/2L2AyUL6pUUdYPyt7G6m7zOuNmT2fnhP+ixwjc0X+fHHmqgKgdXL/B+6kI@vger.kernel.org
X-Gm-Message-State: APuU4Z+FEGV7QgNZlN/VIwg5JUGaGMPBUWuj/k0VLKy53SNMPjlcc90Z
	/1O+151tMU7vKzrBax9r85ka0a4AdZw5dVBbtH4TXoVuf0TB/zNk+eP9KV9ri9wavlKWg23Q/HJ
	QhlcOb+dtM69IdUCBjBofo+mNIMKcBh0f77PgJvyMONiwDwtd47uc8jncRQDYUpP40Y79FwCm
X-Gm-Gg: AZFdTZenG2nzuB0ecshTnBPNfJwhAz95BOrp+x4osbc6yBwzPNNNlztMf2/TUarrGu/
	Tjd9kjQ1ay99dOgJhX1ixN5CRHXtGYEagQY/MfHXpBx5sVCQqsAsGBvpYnR+Z8bMv626nU44Xwr
	bqVayfoORwKzCdPQvwSB8VE4Xz711dA4FudUZ7Z4wXiwQksIOyD1PSxunKwredflpscOkI9aHfr
	p+CQy6bc1Uy+7sjdmBSmpeiJAt1lqgUB71zGt0F/OFRldmIjtiEytNC3sVePm+kFa2GbMF59Z4k
	SBfvKl8tvPoUV703Tlf3/L+BHdi/XJeWrxukGEYe4ucr3wqq114MBwCgbl2gGUTsV6Kd4dLUnZW
	uddsAq8s39QyX/q29LQRplmtu1g6nF8ef8yGbJZjQpQA1gCXTTk/zCuI7uJW3DguTuzjCUx5Teb
	B8KFFukwtQRw==
X-Received: by 2002:a05:6a20:1523:b0:41c:95a5:2c0b with SMTP id adf61e73a8af0-41c95a568edmr3769534637.38.1796900313851;
        Thu, 10 Dec 2026 02:58:33 -0800 (PST)
X-Received: by 2002:a05:6a20:1523:b0:41c:95a5:2c0b with SMTP id adf61e73a8af0-41c95a568edmr3769525637.38.1796900313359;
        Thu, 10 Dec 2026 02:58:33 -0800 (PST)
Received: from hu-apateriy-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce17475cfd8sm3376231a12.29.2026.12.10.02.58.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:58:32 -0800 (PST)
From: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 16:28:26 +0530
Subject: [PATCH v3] FROMLIST: remoteproc: qcom: Fix coredump segment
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
Message-Id: <20261210-adsp_ss_dumps_parse-v3-1-bef12d250bf8@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIANGFGmsC/33NSwrCMBCA4auUrE1Jpg9TV95DpMRmYgP2YcYGp
 fTupl25KG4G/oH5ZmaE3iGxUzIzj8GRG/oY2SFhTav7O3JnYjMQUEoQFdeGxpqoNlM3Uj1qT8h
 LA6h1ZUsEZPFy9Gjde1Mv19ito9fgP9uTINftfy9ILvlNCShMnpsKj+eBKH1O+tEMXZfGwVY2w
 A8lxT4FkQKBqlGqyJS1O9SyLF9P2T0vCAEAAA==
To: Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
        Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>
X-Mailer: b4 0.13.0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0MyBTYWx0ZWRfX/vTJd02MwatD
 7A/IPVR1ns1s0LzjbZ8vmHL0u6EDhQUPcPADKGI/wYxk4Ex6S+/UCYVdJ9ybUcstwTETGLeNYJO
 MQvBYYKHyz1rPLJiipN2uUbYR+FtZN8+mW6QhilhPDnc+ALYNr9mczaimfQWSLpN0xOkxFsE+SL
 YsvJEwbSEBzWG1MkPDsqq+txpjH4cAR3KoZhpmoVr7u8nkMp4G2sDonJL7STMVVpSnfzRmuADux
 VO5/RI7gZ0+jrY4u2mYKI8vibKBL3xf9Twu/WHt0wSyGXKSMmSor+xAg28YfkbeQSuVvNWulUw/
 6mZgHYwe2ZVt4jzZlT3Cb7v1pnjyXi+WxIQuasXiDXV5wXRYFPMBfbbVw0gU2QdmbwRimeCSz0W
 Ju5n7AgDG/0Jf8UzNNkgfPk/IovwtAGF1P9mEHlmgHgNuADCe9dpD+4PnVFtFUF9guUUrKBa4+r
 GoqE4i8qzrsJUpbKngQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0MyBTYWx0ZWRfXy2jWDTqMq3ha
 xL7LhtS5d3ewAPGGZ6rioyrFiPSyb+g6gEKvQHbutrE7Y62KAQc7B7wG5mwpSmRwCi2IDpCMe/7
 5ofJ9VTbxVgXsM5KfxjNonIVSNRKoVg=
X-Proofpoint-ORIG-GUID: SVV4uk6gu9ZufKPhPKNWZ6DPFTHwhrjD
X-Authority-Analysis: v=2.4 cv=QtbLTlyd c=1 sm=1 tr=0 ts=6b1a85db cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=BVzSwJXnUA1uiihHsbYA:9 a=QEXdDO2ut3YA:10
 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-GUID: SVV4uk6gu9ZufKPhPKNWZ6DPFTHwhrjD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 impostorscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 spamscore=0 phishscore=0 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100043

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
Reviewed-by: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Signed-off-by: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>
---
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
base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a
change-id: 20261209-adsp_ss_dumps_parse-6d2eaa9f6e2e

Best regards,
-- 
Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>

