Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906752;
	b=fUeJVF7U/jsjD4F0aEyzs7xMIsnzW3HOxVWVasAdy9D6uAKxd7S/ckF+Z6kHYDNlG9SI
	 Zf/xJ7AK/8LhDAHgq0yMP5i3U8aDR4TKx72alpr+nr/rGI98wVAMvtagQl9HuZcwF+c09
	 DzOzTDiOQwePRLlO4RZN4rLfsE/f7HqiWfB1RMROMFYnxzNsk59zaEXb1eFshu5F/Wm/N
	 GJOn0adBFLBeJhVsnpiSM5Als6OmwCgLQB4n8fKh1ocrHD7bVoa0uvTHWIzZzRGm/5uEU
	 HMovQChSF7dReZl9kcRvXpKr3XCITkA7Qf+sUKstbm9RcP9lt43f4A54V2MX3L6klKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906752;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=MJWiDFYzFnrJd9CpWvgyIAWdnv2oQu+XAQ/nW4xImV8=;
	b=NblIbgbqALOY76OmX+vmNM7Ucy8/x6+QkaiaHTjzGc1DU2hvIbkD/kStUgPSLutv+vQI
	 Vdk5g+w7j3l05qSGzJ496iXQs1vJg/1tAlh8alPTiw962x1Bzn9pm6ISLOtwd1LrHuEN1
	 G1959km0tRatzB2mHXIzD9OAQ++5CIZxzHxAsT5hjIzhzJ0n3XQnt4vO+EwsGqCsdSOVl
	 ooYcqpP6n3E7AlVBrEO8ifOu6f519KlxLDDrxatE4Hi1gIYLm630sI2R8CDHntR7GBT+i
	 MAdhwC4HwsgfRXvdLuml8h7IrYUCjONrh6mUcIzLlijgJOQbIkz/nsv85cSDHVwGg1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MVanzJLV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AFi8KKml;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98343606A31D
	for <linux-remoteproc@vger.kernel.org>; Thu, 10 Dec 2026 12:45:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98343606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MVanzJLV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AFi8KKml
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7J10u3177849
	for <linux-remoteproc@vger.kernel.org>; Thu, 10 Dec 2026 12:45:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=MJWiDFYzFnrJd9CpWvgyIA
	Wdnv2oQu+XAQ/nW4xImV8=; b=MVanzJLVnf/U6C8GzcRjS1VH+1hn5SompTy59V
	wnejF+43r+PRkgZUlsdSp8Win0RFhvrSRCIwzxRsE0uzlTMwJ98EQ965+RW74J7A
	467ZAr6rdQ65SaJt/GNwU/R4HZDItv+ZN2D7UnE5lihkOLkrBNJbG7N9S+IrfizQ
	fxZu0ugjUqvMf0TT/xlmkYHdiV9K4+81CtrtGcJyk2fkZp5E/5gBtv4cDDeyjuAO
	6ULrWI34oW6K5pxxxfzjaoDHaypMQZ0W80mfLbcuDDH/4t1+x4i/o1Q5g/9kVIw4
	1zu/CcfHTt60R6KoUHWPqodRi2EmcRDXkTcD1liX6sFz8Vqg==
Received: from mail-yx1-f71.google.com (mail-yx1-f71.google.com [74.125.224.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqk8h5hu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Thu, 10 Dec 2026 12:45:45 +0000 (GMT)
Received: by mail-yx1-f71.google.com with SMTP id 956f58d0204a3-6803d3bdd31so99189d50.0
        for <linux-remoteproc@vger.kernel.org>; Thu, 10 Dec 2026 04:45:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796906744; x=1797511544; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=MJWiDFYzFnrJd9CpWvgyIAWdnv2oQu+XAQ/nW4xImV8=;
        b=AFi8KKmlYyWI2PLoY2GZ2emuh9YskhcGQhXSUviXWenshJcNDhMVfyDLQ9PFfHqkYn
         Ii+JgIyA9FLyuYn1blcsJyyh02ipWsIn54cTDuBpbZJtf6eai4rZvKbuJtfLx3ylkjRF
         7OM6sTe6A2pTks8R0df/kMGXUuoVTjPxu9EGRbEEAe06WpkBezY6k6ZNUXrujUicEEVG
         Y/Lv/y/NenKYGOA1yX/Wzuho4EYv6joGkUjuoDwu3SWuq7pOJEHlbkqkGjXiz8MlQqLc
         TFIRkWBjbC2vIOwilzcatfuoFZtZhEjbnTPRTTUdfxhEqizyqMCGCo5eifvuYpqRije8
         4bKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796906744; x=1797511544;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=MJWiDFYzFnrJd9CpWvgyIAWdnv2oQu+XAQ/nW4xImV8=;
        b=dd88NShhDaR9caMo6UN8hfXrxzebcrqZuWXKlxOW3v0KRQmdrqiB5RxHxq/eVOrgXU
         d8/+cvzFXZO4oNdb6OFtD2slO95XKp22YaupUgLGBlR2AFBnnpYZc56FNp0i6js8H108
         E43Pi9h5NGg1AQ9YfIH32blHBCFE4H1dBsax2Ad8Y+QHHYtVTA42I5yWuzzGAOsDFO5w
         YovBbP+1Eqz7gp27fuMLlfXLpx3KXFVaPM1Ed+2PEyVGhVY46chSqoMKpKRAU8OEGI/u
         AI2JW9ObjJ32UWbC3oJTGe5uZdM879tjV1eFmW74DcYySeCGahBDo3ZwJsS+DFSxpWwf
         7CZg==
X-Forwarded-Encrypted: i=1; AL+hErEETz4wtdFAMJ+bedQUtZJI+MnLyQgqpnDEkRVl/cplj24d1O0aZ6/gFN5pRHRKUDPjbZ2KAg63YTpWGqBukU0n@vger.kernel.org
X-Gm-Message-State: APuU4Z+ys0aa9pTUehCWo/jdhNt1zxUGcv+AF4zsMkw2Fi7Y4JJaU4N8
	657PsRsf0i+O6Mbgy9BTmCPEnsJTLgXPuBJWzIPSBFuOUEbkhhNfHiUF+DkLHUauUfDWb7yRQkl
	LEJpVmc0H9fPOqHGGZ3MT5u4ZlIJQqM89O63yV1+uuSnJ8qPZlLXTLmJda0kkt7f2OLHNh7o+Vj
	DLo3xhik0=
X-Gm-Gg: AZFdTZd7c0UgOsgnI6TRPQdIMKFm2XvdZbZNqrIYMKgsm0buiT4igz3t7zcuWYKN+nT
	/JuvxrpQQwiizZHBWCfyhZbsr4EEn1p8mKThHguL8cN+O4OWhTYePNAVsCZ3IKlHMnDf7/sryDT
	VwoeOG82n2b4X54X73h+605Z81wcE1RBkZHTEH78ZalEmwV7Rx7CM6+VfsCSueR0P801IEk034Y
	lr5dwx0Ypu/sV1sRQXWUykn8FrmfQh02SOHCtjUakPTJizU9ziY8VHAoCOFIkQJo5qLP1CnDtBt
	J6ijDy9e+QvtFDmdafvCC0pEWSbmbO/fBypDpfzH4mZAQclvEeNk0d4b/twl/+rlPzuAxoYi3RU
	uBDfmVvwr2bwPnWwW+PIKi8aXZzB0GlmbgZUGZNVjaw0IR5LawBYizFUaGmRXoQt+Jz8qa71Po4
	adKuh7DoIuYw==
X-Received: by 2002:a05:690e:80d:10b0:67d:be3c:9594 with SMTP id 956f58d0204a3-6802db333c0mr1847645d50.63.1796906744282;
        Thu, 10 Dec 2026 04:45:44 -0800 (PST)
X-Received: by 2002:a05:690e:80d:10b0:67d:be3c:9594 with SMTP id 956f58d0204a3-6802db333c0mr1847635d50.63.1796906743654;
        Thu, 10 Dec 2026 04:45:43 -0800 (PST)
Received: from hu-apateriy-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6802caf3b59sm2835811d50.14.2026.12.10.04.45.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:45:43 -0800 (PST)
From: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 18:15:33 +0530
Subject: [PATCH v4] remoteproc: qcom: Fix coredump segment addresses for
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
Message-Id: <20261210-adsp_ss_dumps_parse-v4-1-297e8cce78cb@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAOyeGmsC/43OywrCMBAF0F+RrE1Jpg9TV/6HSEmbiQ3Yhxlbl
 NJ/N+3KRRU3A3fgnpmJEXqHxI67iXkcHbmuDSHZ71hV6/aK3JmQGQjIJIica0N9QVSYoemp6LU
 n5JkB1Dq3GQKy0Ow9Wvdc1fMl5NrRo/Ov9cgol+1vb5Rc8lIJSE2SmBwPp44oug/6VnVNE4XBF
 naED0qKbQoCBQJVpVQaK2u/UPEfVLx8hVaCgVSUVm1Q8zy/AQnh8DNTAQAA
To: Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
        Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>
X-Mailer: b4 0.13.0
X-Authority-Analysis: v=2.4 cv=UO1Ijyfy c=1 sm=1 tr=0 ts=6b1a9ef9 cx=c_pps
 a=ngMg22mHWrP7m7pwYf9JkA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=BVzSwJXnUA1uiihHsbYA:9 a=QEXdDO2ut3YA:10
 a=yHXA93iunegOHmWoMUFd:22
X-Proofpoint-GUID: XHcWzicj0zeroC6xiyCVGpEbO9qWCPWz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1MCBTYWx0ZWRfXybtJLdJieaYa
 +Ds6AuE8x3U+k2mAkrywPgNNvYiddF3FG5PDF9+Ig4+/5KgX4vgEmz6AYIHEdNpmYR0OLkN1pLx
 olhciTCafAqAZ1m8DHhB6ynvUQIvmaXfaGP+J+8fqfXlFImUTdVR8EsHyg1jeD3BUQhknzv4eSf
 gxPlPZUXqmmdRD3t2DCZCcAXugwmfejXeaG+Zdj0pkSLI4y/wE+rx1Mir462dYUy9sWbr0TBCHh
 HY4KPVpqoOx3SeJ9DZQ8K3gg8SvIwjjGb+r17PDkD4j1HEv0mqIAYLjFQ8JrEIK9tzBFzEQ1Q4H
 2CKRke7y5MaiGVNM5Y5Nh/OkyEqDkYp5t3yq/685DxiTgtF2Dn/WrLa0mKfR6tl8X7W+fec+4Sv
 YO/jGLgfEvc0aq4SW2v1XGBay7Nq+g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1MCBTYWx0ZWRfX3DJ38lo4nZ6F
 dPAkZsK2n++lrO51uFpUUsNwV2nK+jVzk5MATvmLDUwdm2EbOZY/nct4pTjwXplxoU7YeTt+E4t
 3YFryEoumhQhHanwV2vqbftt0mfLzZQ=
X-Proofpoint-ORIG-GUID: XHcWzicj0zeroC6xiyCVGpEbO9qWCPWz
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 lowpriorityscore=0 spamscore=0 bulkscore=0
 suspectscore=0 malwarescore=0 classifier=typeunknown authscore=0 authtc=
 authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612100050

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
Fixes: f18b7e914fd2 ("remoteproc: qcom: q6v5-mss: Register segments/dumpfn for coredump")
Reviewed-by: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Signed-off-by: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>
---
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

