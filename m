Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796820084;
	b=gNimavlCggV5PYaYVjle08VHmQyL3p8vjRfZhDaIq28CBkmc9q/HHEd6mv2NwIfmuQ+7
	 39L/A87k0Q7W4IkSgRIcV6YX+E9Uw3798FzeS7WgsPxmCGeevq4KTBBmbmSn7RePB7E4I
	 ybYCn8Rb1KCiDW7KjG+Rvy1AvTrOgbRVZX2o14LThJqzuzHV3MbmfPKTM/L/1RVI2QkYD
	 ULfOtDCRX22pNe11QPmTCMrXlmP5OeCuhj7IptK319fDPHWtNlimKHGmkOMb3PKu7DkTf
	 3B3VCA/lK8RBgNbFi3HEKFsdopq4eABnh+KEY5UIu7rPooJe2sLD8aUrCgc4xZHAExA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796820084;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cIGI+0jyp2jbO0JQKPfB2cPvgMnNBPIxVeYL4e9y3K0=;
	b=feGOGJ6mstyXi0zrat/Fb3oMOF/ldFvWvUsPtw68kg1mRt1G82z1YaAilZdWwufXdK0l
	 h02JP1w/RzNrFTGOfChQjCaPAFN94tBTAlI0CzNUCrLnVXJAVeRNlFAOvN93exqw+imYo
	 ddLy1vEeyc6AA5bax/ucn3YRpecOr6jDGFk9NrYBgUZ64I8C0f5zANR9DDv1aR3G4Kly+
	 NoDp1LtVLS1dB6vy3f6wyQlmiQNVJx1jxQElXKZ0/6oBF07vbHVQD1gEBnI5WvhiIl8Ol
	 rRmOE6uOyiyIKdEB66fpqwcV1c6OQHx8iYWf6wJ7IC4PXwXKiSc3VvaiyV2pc5nRSUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lbjyrwbi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eDu+G51w;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44E40606A31D
	for <linux-remoteproc@vger.kernel.org>; Wed,  9 Dec 2026 12:41:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44E40606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lbjyrwbi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eDu+G51w
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASj5x3088203
	for <linux-remoteproc@vger.kernel.org>; Wed, 9 Dec 2026 12:41:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=cIGI+0jyp2jbO0JQKPfB2c
	PvgMnNBPIxVeYL4e9y3K0=; b=lbjyrwbiA3NS0+P6ayDNp0Cjt8kl8GI433gkwM
	RKsW1Iv/gtPyfOzk1C6o3GnE65y5z0tP+KUeFOnuQ/MnMWvPFB6iSYr1nXT7+Yw9
	rUmJw4yViurMWJMJKr48JyHcfy2xSco/OtFROqZ1FlUlEb1dBPUkcaW1kbUk7ak0
	OfNYzEdcCDfTFr5KAZrfrbXloyeme+y3+ZPhiuqauJvm1pHAVGYp4yeu4kHEyaWU
	CAcbWs8aeH5CMnwI0kobp2Vk5ptJ2GE2Dhbf0k350g6ROVZQ3xX75FUaRkwAdEwi
	cSEI+J3c+Q8yIKX/2raf376rkb0f5upCjwVb8FKve/QhfKWQ==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf173sfpa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Wed, 09 Dec 2026 12:41:22 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-ce13c91257dso470507a12.1
        for <linux-remoteproc@vger.kernel.org>; Wed, 09 Dec 2026 04:41:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796820081; x=1797424881; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=cIGI+0jyp2jbO0JQKPfB2cPvgMnNBPIxVeYL4e9y3K0=;
        b=eDu+G51w14v/B9Ggypbk5HL5h4lrH1msD4yeSkSIz+e5feC+KE+Eu0/YMq//vgxDyQ
         5zmJCxM5jEYyXDSV/s0Ladc3wkPkI0iPB3GUVr58jrXCcziYcYmEqlZs2g7zO8OPvTzT
         VhhUIcgZI01YDZ6WxZVP4Ae+Zq3qBUIo1BkBlYf12hF1ty26Z0ELgowVqS7S8Po8mWsi
         XwQz5Oo/swtlOYCTElHn2WnAJvytyuJxBhJYkZP/ltOwax2SaqUDEFoqatm9ZLtbDXpG
         Ig8CiJzyTAMEGN0tqACRlxSxUJ6HGSok0+C+eh98HIvjx0JA/v0qy1rqd3c5iwIockYF
         nrkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796820081; x=1797424881;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=cIGI+0jyp2jbO0JQKPfB2cPvgMnNBPIxVeYL4e9y3K0=;
        b=CmZPLHaZXDYWLYFDxa65m9GDggH65Cw4sr8W6cpm4ycnmqya4SfRfQryWMtidjmPes
         Lwj4/XQT0OI9HIt7tPpDF51BHtoO5yoU1fI6lNKB7Gb48AiF1VJiYkyX7eB3VPGTfqqH
         n8XsayKzSCVIrDKrSvPykQDiXdSADvmvw17KslcVTm4ZIJqr0W6WaDLIgBKIKRDE44k2
         Br+BRwf8EVZU3sAntXZnSndvwLy9GywwCunPQf5zPZmTwVXH2WPQNW+/nMLJm/18cyZd
         ij2zDSVsrghH5G1B4EMm7vNUljRlKKnnIWQLIA9Wgd5qGD54zDcaqDfzydHhR6yiGHrM
         hWnw==
X-Forwarded-Encrypted: i=1; AL+hErEgONagGCsvBYJECEduXpCBbbjle2C4e6dOYYuMvgFIT4tlc/3QC7WgwRSS3lmhDOMO/oqRx030e7hfe4JrxJPc@vger.kernel.org
X-Gm-Message-State: AB4q+uHpAFyH83mK16Uh3HytNNKawJ2DHqC3+EwHP4Gg0Pcqtggwt3/K
	98CsxmUrIE/mVCiuU0t7b5hMbfANh/zAi5AJl3RsR2J08GGvxOukColtLQwlBeZQdxY5550aQO7
	S7sYY72m0woaOre2/s8BDNLqhOC4/cF+/5CIS4ryNu2KD7c2AHpIUNKrIPjHeFA5DpufaElTo
X-Gm-Gg: AZFdTZcN3qTb9v9T5rUrA6zWUaTnVVA3TM5BiezaPhve2kagtHS3e8oUCdF5jLzxE4h
	/uCVwfe3qNG0qREJeQfw99v4wsG1M0ILDPiu7uG3Ov0fPhT/SaH6xiKJsdZ2QOiEClpMsSSX4KE
	Wwc3SvfVesX/zB+qxUIv18YE7Gaxyf+Uf011IGtA5GWxIYXnxoECeo38jBDth3TjbsHSi/fln7Q
	cQJIDeFEzXfe4+BvpeK7pmN5eK1Mna41RoW6LjLNwuCggspRYYnxOTS6NpLZQ8f0gHIRrupMK3T
	iR3M/toO6zpWUVE/lQiKOQeRQ+Lc2rakAuERWU2ioQ7WTWxt3JoSe7XRKjBj0gi1at+LrArFbl+
	T7c8E7pb1m4AP4DcUW4zvh34Ujdp97M4ApCyQFqQsAznMQWrcAgfJ6gbwFOpwNSGSoDfyQ6S+f2
	HgBkuHzbTo3Q==
X-Received: by 2002:a17:90b:4a05:b0:3ab:1481:69e5 with SMTP id 98e67ed59e1d1-3b86f6ce813mr3192393a91.11.1796820080839;
        Wed, 09 Dec 2026 04:41:20 -0800 (PST)
X-Received: by 2002:a17:90b:4a05:b0:3ab:1481:69e5 with SMTP id 98e67ed59e1d1-3b86f6ce813mr3192376a91.11.1796820080313;
        Wed, 09 Dec 2026 04:41:20 -0800 (PST)
Received: from hu-apateriy-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8844cc080sm2092228a91.3.2026.12.09.04.41.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:41:19 -0800 (PST)
From: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 18:11:16 +0530
Subject: [PATCH] remoteproc: qcom: Fix coredump segment addresses for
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
Message-Id: <20261209-adsp_ss_dumps_parse-v1-1-b8025d44d9e7@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAGtMGWsC/x3MMQqAMAxG4atIZguaoaBXESnB/moGtTQognh3i
 +M3vPeQISuM+uqhjEtNj72grSuaVtkXOI3FxA37lpvOSbQUzEI8t2QhSTY4Hxki3ezBoFKmjFn
 v/zqM7/sBSCkdRGUAAAA=
To: Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
        Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>
X-Mailer: b4 0.13.0
X-Proofpoint-GUID: cdfjs76G4w3HPiGaUqxurn6n3jhzFtRP
X-Authority-Analysis: v=2.4 cv=Ut72pOwB c=1 sm=1 tr=0 ts=6b194c72 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=BVzSwJXnUA1uiihHsbYA:9 a=QEXdDO2ut3YA:10
 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0NyBTYWx0ZWRfXyXMIV5ObVLCJ
 U/V+opNlnOgWkfyGa3yNXFKqpDOXu4vv9oUnyCzrsr3Pk0ou7kE0WELVBeAEJbsLA/z0AE6W8l2
 AtlNSdD7wmHS3iNrdQTUZrHDhr78S30=
X-Proofpoint-ORIG-GUID: cdfjs76G4w3HPiGaUqxurn6n3jhzFtRP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0NyBTYWx0ZWRfX/xF3vuAtxKSa
 bRTBcQgvM9YaSTrdBxbwd6WoHgNx3++iTV51PsC4AhQY6BSgQFMTqNsuX8dQE6uUg22muVgaR7w
 DzxsnNivLp9IcHyaZW4FFaiG1U+Yx37t8a0SPuZ2AKSY3xtAc4PXVBFQ8D+Oq7jmXaRveg2/z5v
 QHCEpLwAHB73ZXmFAhUn0ncQHxkRjmJn18NCGMhsEIElmN+hQzxIIqc7a5tQi9IMzBhN0WmG1uC
 Rf6AexFXxl18ygG5Hw1i0FE4iCi5XnMR7iTa2HeRRlEvFsI5ZAw04/RlW8/yhsQxNsfIlKPQkRM
 9y8EBerMLd288tDLSxqE2BWOvqiuax2zx4pezhSY8HNxV9M13XEHRP7IDBgLF5btOnvjCWMWwX/
 E85RwlrtdgX2jgNjhT1wMv+wZ3iSGCJp5m2Qf/9Wh5jb3SwcdnylJvKdHMQKmvo95TOH5Q+iQud
 0sAUd6soizbv5tWhMEg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 phishscore=0 bulkscore=0 spamscore=0
 malwarescore=0 adultscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090047

For relocatable Qualcomm remoteproc firmware, the ELF program headers
carry link-time p_paddr values that only have meaning relative to each
other; the loader places the image at the carveout base (mem_phys) and
each segment at mem_phys + (p_paddr - min_p_paddr).

qcom_register_dump_segments() currently registers the raw p_paddr as
the coredump segment device address. The coredump core writes
segment->da into the p_paddr and p_vaddr fields of the generated ELF,
so when the carveout base differs from the link address, the dump
carries stale link-time addresses instead of the runtime physical ones.
Tools that map the dump onto physical memory then see every segment
shifted by a constant offset.

Pass the carveout base to qcom_register_dump_segments() and register
segments at their runtime physical address, da = mem_phys + (p_paddr -
min_p_paddr), when any loadable segment has QCOM_MDT_RELOCATABLE set,
mirroring __qcom_mdt_load(). Otherwise keep da = p_paddr. Since
segments are now registered relative to mem_phys, change the da_to_va()
callbacks to subtract mem_phys rather than mem_reloc so that segment
contents are still read from the right place. da_to_va() therefore now
takes runtime physical addresses; the resource table is parsed straight
from the firmware image and does not go through it.

For non-relocatable images mem_phys equals the ELF base, so there is no
functional change.

The wcnss and wcss drivers used qcom_register_dump_segments() directly
as .parse_fw, so add small wrappers to supply mem_phys. Apply the same
fix to the open-coded equivalent in qcom_q6v5_mss.c, using mpss_phys.

Signed-off-by: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>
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

