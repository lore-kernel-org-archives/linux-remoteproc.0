Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253906;
	b=WyFK4zmjqv+GXPKSnO225Aa7NZN/4me7QlgUD5zVTygu/L+acBJl3blWOTPwpVwZPT4d
	 fU43RQwHZCNLLhTV6X9YOcpyaaafcu7XGPW+6BP6XmQejUhat7+a7nlgSulEOHJo8iGck
	 vVvFh4Ymhxz6wqE+Ob7gm3BSiEwZdDZoguNJxhf+PIIfM6HQUL4iGRmEn9lHx+oR5eays
	 C4Ab68ueYGhUM4AZrUb01DRP1HoZrVm/iS/B0T4oq/WLL5AB7Awi+5NKps9GowLJHx7o3
	 OlV3loi+vVcu9GtbUUWt31Zj38C41ZUkjkLMrxg/ZL9087J0f6NHdpvxeOfz7HENFqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253906;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=bN/IlTsy5Y4E/Omj1t85ScrXEBs39ycLj1jjG/J3cvU=;
	b=25QmLUGhNG5d3J3Fdg8UzhQobGxKdrDDB8009DrJVNamt2yYGeaPsNgsEYY0yfIsSnB8
	 k3/Z7ZJoMXgYFUK5uMlvkn9yTj2LLBy6yUnRtYJIc59vPTqG/M42WGgIntH+A6PeLBEII
	 P5mnDlGKrRjEG3ulYOgStTAdbrU5LWIyNF1GhG7N8faLset4/nkw1uirEWW5nD2u6rlGd
	 RFFGqahPNa6ZvZbydT/uS35E5fPR/JeUhhIA2CgjPKb4yq0Ow7J7f+fBEDGI+Wx4WapT2
	 X1/P1MbfTsyzwDxNxHRYXhJYaUOTCgSp8VhzVtEGVOA445KoaNnC8sGJxvAj7eB3oyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mXLO8Rjv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=imkiY61u;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F862606A6A1
	for <linux-remoteproc@vger.kernel.org>; Mon, 14 Dec 2026 13:11:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F862606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mXLO8Rjv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=imkiY61u
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHFlC1994950
	for <linux-remoteproc@vger.kernel.org>; Mon, 14 Dec 2026 13:11:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bN/IlTsy5Y4E/Omj1t85ScrXEBs39ycLj1jjG/J3cvU=; b=mXLO8Rjv5CWEwFlH
	HJpbA0FM/utSKkSi71j7lHhnmI/hAh8iqaAEc6poC74OjCLjphe4GaEDIxjzS71I
	LFFAhj3s8m1H6sHBetkc27zKnk5aKj+W2tX+4TSwDYe8GLbRHyNM+TU45oKWpjP6
	7C+xa3O7emWriMG/TH1i5IbPkxSL6mT7qnaLyQI8GhdUzvthyYoD2p0/OEUrppLI
	JdiAbrIWy0UXkYWjHumOSVFLZa8OHrBTteSGGK8sraoPXz9RjbER8M+96pAbc1gV
	s6pUSeLRwDLJS1YOT7QkzEO3IiebsGGQ1FaiSnVLjtnZadR+l1/h3u+NpN7zaENp
	TB1D4A==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcqw143y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Mon, 14 Dec 2026 13:11:44 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f02c63901aso27441065ad.3
        for <linux-remoteproc@vger.kernel.org>; Mon, 14 Dec 2026 05:11:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797253903; x=1797858703; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bN/IlTsy5Y4E/Omj1t85ScrXEBs39ycLj1jjG/J3cvU=;
        b=imkiY61uGS8OaAKbwQ2ZyFeg5MmzaWFUkw0dKp6c/seh/cRg+tQAWfAMUQq+YcMGSb
         4JeEcsIr9rojtoPlNfgCo4qS3Wk2o3PGk3l4Kk71GlInExvvghHoyV5B1817a5eM9S+U
         +KRKvGU5irJfgvy2adn3eAs9pjNalutRHI+i8olNH1kZWDP9XwUu2VnO4WIUAXT4wZuj
         5gFMWsgVZNVXQz5jZQQkQ9TZaHZPzsz9WofCzrPyo7VZlZv9CtKVzrUgfjs883S/NZQK
         Wiy62I2dhtQCrYAUi7L0g293/7zur2zt5ry0jyI2lLGS//GKgts5v3K4Ma5wwct7+zgA
         UkhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797253903; x=1797858703;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bN/IlTsy5Y4E/Omj1t85ScrXEBs39ycLj1jjG/J3cvU=;
        b=G8pP3GIDmWc3SwuXnjZZF78YtD7qe4xoGkfrafZpCePNF5Xiqps+qSwPgYlnS3DJF8
         lxARw8Y/abuNQgfn3Ia4k9kmmzZ9K7vQ0H8WhMFVxAvozhGjVC0Dk7BTTnrs1DEupD47
         yp5uPUYBNGEQfAJNnk/wV6wC5EgJbjdMYpDyQ/ffEN7NK39hlfZ0DeKs02a+Q//URxCZ
         oXhTMUJEsZTq2/iW5mWOw94wrEk8DdbivyiJtvQ9u4ZFWmEiQp3SeSrSL+zKab2T2Uo/
         4N6kKfo1Jlw3q7rsL1ExlSe8G+U9lmH0YuajGde9Lj3ZGdDrMiDllhEzX/2zrKZYPqBk
         CvIg==
X-Forwarded-Encrypted: i=1; AL+hErEWNi83+CmrjE6gFaASL4xXwzaVBhbQFCoQRMmcotyFACiYdu2AwUqZXWDJOookBTR6UNdP5V+Cx8FJfzE1EI+e@vger.kernel.org
X-Gm-Message-State: AB4q+uEc+c/LUX1kQna8QvFS/Nvb1qOwkH7rktLDT9/F5O0wd6XH0ZSg
	De2qkY8gaujabaySvcN4N2IlGyvGXum9ZKFvYq75fokqNrP5SeS5WBrMNreIsmqX672Hr3VRdjW
	MSeRsmxBsoz4+DgHqYI3h8z0VQdTn+5inG+CE29OIu+nVRZlB/F19vf639dk0XJQ4w+U6cpxRXC
	AkoOzw
X-Gm-Gg: AZFdTZcEkzT4uJVMueTFP7J0nDUDGdjANbFg8Pc78DqWdFNG0WXUiImttDRbriILXzq
	xKL1HXsZduM8H6AQUwpcmdIg97cacELSzCwO+IhG0axgepJMmAWYCqi7JV8ROweGlUbwjvQfUmp
	cacafbpZx/HKHvn0+KRwVct4DZixjE3/MR5wHBofNsfKOxhDcLwa+G6hU6rkeparBZweQAhYnT5
	/pci96vCbPGBVe5t1WelrDt31HUfp3XfobsaEVPdlwYB9D69m3wUGSf0WsJ5eyIc64n8Dfade33
	lzGnpdT6lbJE9vrDqiPWMmLebJ6XeXGzqqZL1Dm/Q9Ope/IlRX/kkkq38QK1J6xRmYlQZsMREcJ
	vphb2NCt5AMcyhwFgklZO6WzkXPnGBVW0Nv5Pqe1z2/I9uQ7nw9cK2/aN0Hj0pl46yEwttouo2i
	D4lelzC2Vnvnetaq64t5dEnok2teiK1r+YIV6CdegmvjWIbVqSwdq7PIRefrg/tQ==
X-Received: by 2002:a17:903:1a8b:b0:2ed:2e3a:1fa4 with SMTP id d9443c01a7336-2f4a94f926cmr50044395ad.62.1797253902972;
        Mon, 14 Dec 2026 05:11:42 -0800 (PST)
X-Received: by 2002:a17:903:1a8b:b0:2ed:2e3a:1fa4 with SMTP id d9443c01a7336-2f4a94f926cmr50043905ad.62.1797253902369;
        Mon, 14 Dec 2026 05:11:42 -0800 (PST)
Received: from hu-ajainp-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3bb82e0sm44648095ad.74.2026.12.14.05.11.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 05:11:41 -0800 (PST)
From: Anvesh Jain P <anvesh.p@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 18:41:00 +0530
Subject: [PATCH v5 2/4] remoteproc: qcom: pas: Support secondary images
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
Message-Id: <20261214-oob-support-glymur-v5-2-7099b03ecc9b@oss.qualcomm.com>
References: <20261214-oob-support-glymur-v5-0-7099b03ecc9b@oss.qualcomm.com>
In-Reply-To: <20261214-oob-support-glymur-v5-0-7099b03ecc9b@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
        Anvesh Jain P <anvesh.p@oss.qualcomm.com>
Cc: Sibi Sankar <sibi.sankar@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        linux-remoteproc@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797253889; l=16610;
 i=anvesh.p@oss.qualcomm.com; s=20260313; h=from:subject:message-id;
 bh=wAyezJhyRphSmvVDSyQgzCXS8C9WmrMgmhLsR/Q6CGY=;
 b=Ttl3M7Z520uzlf05Hl/9onhMB0WPJobu7H29o/xnfzoWT4cFCTiT+Uoi2StrSNXO9VqyqfCr7
 +J7ypgZgJMvBYgdZLjwStFkPDEPdl7s8fA5AtUAZr2bKwxkjkdgTyNz
X-Developer-Key: i=anvesh.p@oss.qualcomm.com; a=ed25519;
 pk=8o9EG7gkPe2Er9y9UVCx8MTdcFCwU8Pa54hBZPuduXE=
X-Proofpoint-GUID: THm85nTKgu-5Lh4dk5n3397N8m3ye2tb
X-Authority-Analysis: v=2.4 cv=LvoHWXdc c=1 sm=1 tr=0 ts=6b1feb10 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=RNTB-azo27Ap4Us8TmkA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-ORIG-GUID: THm85nTKgu-5Lh4dk5n3397N8m3ye2tb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MiBTYWx0ZWRfX2S90btuOEZJP
 1CTURK42zw0ajDei02ZNzQyGxYos2WHmxXsx2wqr4Ey7swuNtfEkrGG8mHh6yCwDUVHVjzu0aMO
 bSCCl8RSP3wpvutH4nqD8XBVMCwSY8hheuXtU3bExlvt0bUXP9QCQmB8x7PRDbt0B4a2gIwIkkR
 myXgbocxjZKE00rOw1AR/rBibvIruJUQTbOZuApvKKpu4zN0FA9puwjZ2/0DUKpyLye+Z/+SKTN
 W05G0sBBfeXyEKpvUFekGiXHOvvoN0g+ypw2JkgyqyYyWnb055vMz5927Lw/G9RMBGzVhhrMkLA
 nwXoqQAOZmk0d8yrssXInQVDjZrcQkjHeif09vQ8WgEYMxGzRK26q7B9+uuND0w/MX0+bIUuCxH
 VviK+0z51KMm+GsOyRpGVh6E7CaRlMY85JcGeQPY0VUuT5TCPdRFX8xzeK/o1jIaHmiaGrPtojW
 doAW4GD2M6bpLG5Isww==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MiBTYWx0ZWRfX1l0G4yq9yW2o
 7B+dVgULYrQ2VAMBFz6UlA2vIH78ivrb/9dE7/I+FOnHUXB1jJdBp95J8svda4B8f28dJThH0WA
 Jfd7PrKnOZd6xPFXWh3/bAm+jNVl/8o=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 spamscore=0 lowpriorityscore=0
 impostorscore=0 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140052

The Out-of-Band Management Subsystem (OOBMSS) is managed by a common
remote processor and consists of two Zephyr subsystems:

+----------------------------------------------------------+
|                         OOBMSS                           |
|                                                          |
|  +------------------------+  +------------------------+  |
|  | OOB-TEE                |  | OOB-Non-Secure         |  |
|  | Primary processor      |  | Auxiliary processor    |  |
|  | Primary image and DTB  |  | Secondary image and DTB|  |
|  +------------------------+  +------------------------+  |
+----------------------------------------------------------+

The primary processor is the Out-of-Band Trusted Execution Environment
(OOB-TEE) processor. The OOB-Non-Secure processor is an auxiliary processor
that depends on the primary processor and cannot function independently.

The PAS remoteproc driver currently supports one primary image and its
optional DTB. OOBMSS additionally requires the secondary image and DTB
to be loaded, authenticated, mapped, shut down, and released through
their own PAS identifiers and carveouts.

Add generic PAS support for loading, authenticating, and mapping a
secondary image and its DTB, then shutting down and releasing both while
keeping the existing primary-image lifecycle unchanged.

Reviewed-by: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Signed-off-by: Anvesh Jain P <anvesh.p@oss.qualcomm.com>
---
 drivers/remoteproc/qcom_q6v5_pas.c | 283 +++++++++++++++++++++++++++++++++----
 1 file changed, 253 insertions(+), 30 deletions(-)

diff --git a/drivers/remoteproc/qcom_q6v5_pas.c b/drivers/remoteproc/qcom_q6v5_pas.c
index b5c922416cd1..36ce0f052c69 100644
--- a/drivers/remoteproc/qcom_q6v5_pas.c
+++ b/drivers/remoteproc/qcom_q6v5_pas.c
@@ -56,8 +56,12 @@ struct qcom_pas_data {
 	int crash_reason_smem;
 	const char *firmware_name;
 	const char *dtb_firmware_name;
+	const char *secondary_firmware_name;
+	const char *secondary_dtb_firmware_name;
 	int pas_id;
 	int dtb_pas_id;
+	int secondary_pas_id;
+	int secondary_dtb_pas_id;
 	int lite_pas_id;
 	int lite_dtb_pas_id;
 	unsigned int minidump_id;
@@ -104,8 +108,12 @@ struct qcom_pas {
 	int proxy_pd_count;
 
 	const char *dtb_firmware_name;
+	const char *secondary_firmware_name;
+	const char *secondary_dtb_firmware_name;
 	int pas_id;
 	int dtb_pas_id;
+	int secondary_pas_id;
+	int secondary_dtb_pas_id;
 	int lite_pas_id;
 	int lite_dtb_pas_id;
 	unsigned int minidump_id;
@@ -116,17 +124,25 @@ struct qcom_pas {
 
 	const struct firmware *firmware;
 	const struct firmware *dtb_firmware;
+	const struct firmware *secondary_firmware;
+	const struct firmware *secondary_dtb_firmware;
 
 	phys_addr_t mem_phys;
 	phys_addr_t dtb_mem_phys;
+	phys_addr_t secondary_mem_phys;
+	phys_addr_t secondary_dtb_mem_phys;
 	phys_addr_t mem_reloc;
 	phys_addr_t dtb_mem_reloc;
+	phys_addr_t secondary_mem_reloc;
+	phys_addr_t secondary_dtb_mem_reloc;
 	phys_addr_t region_assign_phys[MAX_ASSIGN_COUNT];
 
 	void __iomem *mem_region;
 
 	size_t mem_size;
 	size_t dtb_mem_size;
+	size_t secondary_mem_size;
+	size_t secondary_dtb_mem_size;
 	size_t region_assign_size[MAX_ASSIGN_COUNT];
 
 	int region_assign_idx;
@@ -144,6 +160,8 @@ struct qcom_pas {
 
 	struct qcom_pas_context *pas_ctx;
 	struct qcom_pas_context *dtb_pas_ctx;
+	struct qcom_pas_context *secondary_pas_ctx;
+	struct qcom_pas_context *secondary_dtb_pas_ctx;
 
 	struct qmi_tmd_client *tmd_inst;
 };
@@ -226,19 +244,37 @@ static void qcom_pas_pds_disable(struct qcom_pas *pas, struct device **pds,
 	}
 }
 
-static int qcom_pas_shutdown_poll_decrypt(struct qcom_pas *pas)
+static int qcom_pas_shutdown_poll_decrypt(int pas_id)
 {
 	unsigned int retry_num = 50;
 	int ret;
 
 	do {
 		msleep(QCOM_PAS_DECRYPT_SHUTDOWN_DELAY_MS);
-		ret = qcom_pas_shutdown(pas->pas_id);
+		ret = qcom_pas_shutdown(pas_id);
 	} while (ret == -EINVAL && --retry_num);
 
 	return ret;
 }
 
+static void qcom_pas_release_firmware(struct qcom_pas *pas)
+{
+	if (pas->dtb_firmware) {
+		release_firmware(pas->dtb_firmware);
+		pas->dtb_firmware = NULL;
+	}
+
+	if (pas->secondary_firmware) {
+		release_firmware(pas->secondary_firmware);
+		pas->secondary_firmware = NULL;
+	}
+
+	if (pas->secondary_dtb_firmware) {
+		release_firmware(pas->secondary_dtb_firmware);
+		pas->secondary_dtb_firmware = NULL;
+	}
+}
+
 static int qcom_pas_unprepare(struct rproc *rproc)
 {
 	struct qcom_pas *pas = rproc->priv;
@@ -252,6 +288,12 @@ static int qcom_pas_unprepare(struct rproc *rproc)
 	qcom_pas_metadata_release(pas->pas_ctx);
 	if (pas->dtb_pas_id)
 		qcom_pas_metadata_release(pas->dtb_pas_ctx);
+	if (pas->secondary_pas_id)
+		qcom_pas_metadata_release(pas->secondary_pas_ctx);
+	if (pas->secondary_dtb_pas_id)
+		qcom_pas_metadata_release(pas->secondary_dtb_pas_ctx);
+	qcom_pas_release_firmware(pas);
+	pas->firmware = NULL;
 
 	return 0;
 }
@@ -269,20 +311,29 @@ static int qcom_pas_load(struct rproc *rproc, const struct firmware *fw)
 	if (pas->lite_dtb_pas_id)
 		qcom_pas_shutdown(pas->lite_dtb_pas_id);
 
-	if (pas->dtb_pas_id) {
-		ret = request_firmware(&pas->dtb_firmware, pas->dtb_firmware_name, pas->dev);
+	if (pas->secondary_dtb_pas_id) {
+		ret = request_firmware(&pas->secondary_dtb_firmware,
+				       pas->secondary_dtb_firmware_name, pas->dev);
 		if (ret) {
-			dev_err(pas->dev, "request_firmware failed for %s: %d\n",
-				pas->dtb_firmware_name, ret);
+			qcom_pas_release_firmware(pas);
 			return ret;
 		}
+	}
 
-		ret = qcom_mdt_pas_load(pas->dtb_pas_ctx, pas->dtb_firmware,
-					pas->dtb_firmware_name, &pas->dtb_mem_reloc);
-		release_firmware(pas->dtb_firmware);
-		pas->dtb_firmware = NULL;
+	if (pas->secondary_pas_id) {
+		ret = request_firmware(&pas->secondary_firmware,
+				       pas->secondary_firmware_name, pas->dev);
+		if (ret) {
+			qcom_pas_release_firmware(pas);
+			return ret;
+		}
+	}
+
+	if (pas->dtb_pas_id) {
+		ret = request_firmware(&pas->dtb_firmware, pas->dtb_firmware_name,
+				       pas->dev);
 		if (ret) {
-			qcom_pas_metadata_release(pas->dtb_pas_ctx);
+			qcom_pas_release_firmware(pas);
 			return ret;
 		}
 	}
@@ -339,10 +390,57 @@ static int qcom_pas_start(struct rproc *rproc)
 			goto disable_cx_supply;
 	}
 
+	if (pas->secondary_dtb_pas_id) {
+		ret = qcom_mdt_pas_load(pas->secondary_dtb_pas_ctx,
+					pas->secondary_dtb_firmware,
+					pas->secondary_dtb_firmware_name,
+					&pas->secondary_dtb_mem_reloc);
+		release_firmware(pas->secondary_dtb_firmware);
+		pas->secondary_dtb_firmware = NULL;
+		if (ret)
+			goto release_secondary_dtb_metadata;
+
+		ret = qcom_pas_map_carveout(rproc, pas->secondary_dtb_mem_phys,
+					    pas->secondary_dtb_mem_size);
+		if (ret)
+			goto release_secondary_dtb_metadata;
+
+		ret = qcom_pas_prepare_and_auth_reset(pas->secondary_dtb_pas_ctx);
+		if (ret)
+			goto unmap_secondary_dtb_carveout;
+	}
+
+	if (pas->secondary_pas_id) {
+		ret = qcom_mdt_pas_load(pas->secondary_pas_ctx,
+					pas->secondary_firmware,
+					pas->secondary_firmware_name,
+					&pas->secondary_mem_reloc);
+		release_firmware(pas->secondary_firmware);
+		pas->secondary_firmware = NULL;
+		if (ret)
+			goto release_secondary_metadata;
+
+		ret = qcom_pas_map_carveout(rproc, pas->secondary_mem_phys,
+					    pas->secondary_mem_size);
+		if (ret)
+			goto release_secondary_metadata;
+
+		ret = qcom_pas_prepare_and_auth_reset(pas->secondary_pas_ctx);
+		if (ret)
+			goto unmap_secondary_carveout;
+	}
+
 	if (pas->dtb_pas_id) {
+		ret = qcom_mdt_pas_load(pas->dtb_pas_ctx, pas->dtb_firmware,
+					pas->dtb_firmware_name, &pas->dtb_mem_reloc);
+		release_firmware(pas->dtb_firmware);
+		pas->dtb_firmware = NULL;
+		if (ret)
+			goto release_dtb_metadata;
+
 		ret = qcom_pas_map_carveout(rproc, pas->dtb_mem_phys, pas->dtb_mem_size);
 		if (ret)
-			goto disable_px_supply;
+			goto release_dtb_metadata;
 
 		ret = qcom_pas_prepare_and_auth_reset(pas->dtb_pas_ctx);
 		if (ret) {
@@ -380,6 +478,11 @@ static int qcom_pas_start(struct rproc *rproc)
 	qcom_pas_metadata_release(pas->pas_ctx);
 	if (pas->dtb_pas_id)
 		qcom_pas_metadata_release(pas->dtb_pas_ctx);
+	if (pas->secondary_pas_id)
+		qcom_pas_metadata_release(pas->secondary_pas_ctx);
+	if (pas->secondary_dtb_pas_id)
+		qcom_pas_metadata_release(pas->secondary_dtb_pas_ctx);
+	qcom_pas_release_firmware(pas);
 
 	/* firmware is used to pass reference from qcom_pas_start(), drop it now */
 	pas->firmware = NULL;
@@ -391,12 +494,32 @@ static int qcom_pas_start(struct rproc *rproc)
 release_pas_metadata:
 	qcom_pas_metadata_release(pas->pas_ctx);
 	if (pas->dtb_pas_id)
-		qcom_pas_metadata_release(pas->dtb_pas_ctx);
-
+		qcom_pas_shutdown(pas->dtb_pas_id);
 unmap_dtb_carveout:
 	if (pas->dtb_pas_id)
-		qcom_pas_unmap_carveout(rproc, pas->dtb_mem_phys, pas->dtb_mem_size);
-disable_px_supply:
+		qcom_pas_unmap_carveout(rproc, pas->dtb_mem_phys,
+					pas->dtb_mem_size);
+release_dtb_metadata:
+	if (pas->dtb_pas_id)
+		qcom_pas_metadata_release(pas->dtb_pas_ctx);
+	if (pas->secondary_pas_id)
+		qcom_pas_shutdown(pas->secondary_pas_id);
+unmap_secondary_carveout:
+	if (pas->secondary_pas_id)
+		qcom_pas_unmap_carveout(rproc, pas->secondary_mem_phys,
+					pas->secondary_mem_size);
+release_secondary_metadata:
+	if (pas->secondary_pas_id)
+		qcom_pas_metadata_release(pas->secondary_pas_ctx);
+	if (pas->secondary_dtb_pas_id)
+		qcom_pas_shutdown(pas->secondary_dtb_pas_id);
+unmap_secondary_dtb_carveout:
+	if (pas->secondary_dtb_pas_id)
+		qcom_pas_unmap_carveout(rproc, pas->secondary_dtb_mem_phys,
+					pas->secondary_dtb_mem_size);
+release_secondary_dtb_metadata:
+	if (pas->secondary_dtb_pas_id)
+		qcom_pas_metadata_release(pas->secondary_dtb_pas_ctx);
 	if (pas->px_supply)
 		regulator_disable(pas->px_supply);
 disable_cx_supply:
@@ -410,6 +533,7 @@ static int qcom_pas_start(struct rproc *rproc)
 	qcom_pas_pds_disable(pas, pas->proxy_pds, pas->proxy_pd_count);
 disable_irqs:
 	qcom_q6v5_unprepare(&pas->q6v5);
+	qcom_pas_release_firmware(pas);
 
 	/* firmware is used to pass reference from qcom_pas_start(), drop it now */
 	pas->firmware = NULL;
@@ -435,15 +559,40 @@ static int qcom_pas_stop(struct rproc *rproc)
 	struct qcom_pas *pas = rproc->priv;
 	int handover;
 	int dtb_ret;
+	int secondary_ret = 0;
+	int secondary_dtb_ret = 0;
 	int ret;
 
 	ret = qcom_q6v5_request_stop(&pas->q6v5, pas->sysmon);
 	if (ret == -ETIMEDOUT)
 		dev_err(pas->dev, "timed out on wait\n");
 
+	if (pas->secondary_pas_id) {
+		secondary_ret = qcom_pas_shutdown(pas->secondary_pas_id);
+		if (secondary_ret && pas->decrypt_shutdown)
+			secondary_ret = qcom_pas_shutdown_poll_decrypt(pas->secondary_pas_id);
+		if (secondary_ret)
+			dev_err(pas->dev, "failed to shutdown secondary: %d\n",
+				secondary_ret);
+
+		qcom_pas_unmap_carveout(rproc, pas->secondary_mem_phys,
+					pas->secondary_mem_size);
+	}
+
+	if (pas->secondary_dtb_pas_id) {
+		secondary_dtb_ret = qcom_pas_shutdown(pas->secondary_dtb_pas_id);
+		if (secondary_dtb_ret)
+			dev_err(pas->dev,
+				"failed to shutdown secondary dtb: %d\n",
+				secondary_dtb_ret);
+
+		qcom_pas_unmap_carveout(rproc, pas->secondary_dtb_mem_phys,
+					pas->secondary_dtb_mem_size);
+	}
+
 	ret = qcom_pas_shutdown(pas->pas_id);
 	if (ret && pas->decrypt_shutdown)
-		ret = qcom_pas_shutdown_poll_decrypt(pas);
+		ret = qcom_pas_shutdown_poll_decrypt(pas->pas_id);
 
 	if (ret)
 		dev_err(pas->dev, "failed to shutdown: %d\n", ret);
@@ -468,6 +617,12 @@ static int qcom_pas_stop(struct rproc *rproc)
 	if (pas->smem_host_id)
 		ret = qcom_smem_bust_hwspin_lock_by_host(pas->smem_host_id);
 
+	if (!ret && secondary_ret)
+		ret = secondary_ret;
+
+	if (!ret && secondary_dtb_ret)
+		ret = secondary_dtb_ret;
+
 	return ret;
 }
 
@@ -753,23 +908,59 @@ static int qcom_pas_alloc_memory_region(struct qcom_pas *pas)
 	if (IS_ERR(pas->pas_ctx))
 		return PTR_ERR(pas->pas_ctx);
 
-	if (!pas->dtb_pas_id)
-		return 0;
+	if (pas->dtb_pas_id) {
+		ret = of_reserved_mem_region_to_resource(pas->dev->of_node, 1, &res);
+		if (ret) {
+			dev_err(pas->dev, "unable to resolve dtb memory-region\n");
+			return ret;
+		}
 
-	ret = of_reserved_mem_region_to_resource(pas->dev->of_node, 1, &res);
-	if (ret) {
-		dev_err(pas->dev, "unable to resolve dtb memory-region\n");
-		return ret;
+		pas->dtb_mem_phys = res.start;
+		pas->dtb_mem_reloc = res.start;
+		pas->dtb_mem_size = resource_size(&res);
+
+		pas->dtb_pas_ctx =
+			devm_qcom_pas_context_alloc(pas->dev, pas->dtb_pas_id,
+						    pas->dtb_mem_phys,
+						    pas->dtb_mem_size);
+		if (IS_ERR(pas->dtb_pas_ctx))
+			return PTR_ERR(pas->dtb_pas_ctx);
 	}
 
-	pas->dtb_mem_phys = pas->dtb_mem_reloc = res.start;
-	pas->dtb_mem_size = resource_size(&res);
+	if (pas->secondary_pas_id) {
+		ret = of_reserved_mem_region_to_resource(pas->dev->of_node, 2, &res);
+		if (ret)
+			return ret;
+
+		pas->secondary_mem_phys = res.start;
+		pas->secondary_mem_reloc = res.start;
+		pas->secondary_mem_size = resource_size(&res);
 
-	pas->dtb_pas_ctx = devm_qcom_pas_context_alloc(pas->dev, pas->dtb_pas_id,
-						       pas->dtb_mem_phys,
-						       pas->dtb_mem_size);
-	if (IS_ERR(pas->dtb_pas_ctx))
-		return PTR_ERR(pas->dtb_pas_ctx);
+		pas->secondary_pas_ctx =
+			devm_qcom_pas_context_alloc(pas->dev, pas->secondary_pas_id,
+						    pas->secondary_mem_phys,
+						    pas->secondary_mem_size);
+		if (IS_ERR(pas->secondary_pas_ctx))
+			return PTR_ERR(pas->secondary_pas_ctx);
+	}
+
+	if (pas->secondary_dtb_pas_id) {
+		ret = of_reserved_mem_region_to_resource(pas->dev->of_node, 3, &res);
+		if (ret)
+			return ret;
+
+		pas->secondary_dtb_mem_phys = res.start;
+		pas->secondary_dtb_mem_reloc = res.start;
+		pas->secondary_dtb_mem_size = resource_size(&res);
+
+		pas->secondary_dtb_pas_ctx =
+			devm_qcom_pas_context_alloc(pas->dev,
+						    pas->secondary_dtb_pas_id,
+						    pas->secondary_dtb_mem_phys,
+						    pas->secondary_dtb_mem_size);
+		if (IS_ERR(pas->secondary_dtb_pas_ctx))
+			return PTR_ERR(pas->secondary_dtb_pas_ctx);
+	}
 
 	return 0;
 }
@@ -911,6 +1102,8 @@ static int qcom_pas_probe(struct platform_device *pdev)
 	struct rproc *rproc;
 	struct device_node *node;
 	const char *fw_name, *dtb_fw_name = NULL;
+	const char *secondary_fw_name = NULL;
+	const char *secondary_dtb_fw_name = NULL;
 	const struct rproc_ops *ops = &qcom_pas_ops;
 	int ret;
 
@@ -935,6 +1128,24 @@ static int qcom_pas_probe(struct platform_device *pdev)
 			return ret;
 	}
 
+	if (desc->secondary_firmware_name) {
+		secondary_fw_name = desc->secondary_firmware_name;
+		ret = of_property_read_string_index(pdev->dev.of_node,
+						    "firmware-name", 2,
+						    &secondary_fw_name);
+		if (ret < 0 && ret != -EINVAL)
+			return ret;
+	}
+
+	if (desc->secondary_dtb_firmware_name) {
+		secondary_dtb_fw_name = desc->secondary_dtb_firmware_name;
+		ret = of_property_read_string_index(pdev->dev.of_node,
+						    "firmware-name", 3,
+						    &secondary_dtb_fw_name);
+		if (ret < 0 && ret != -EINVAL)
+			return ret;
+	}
+
 	if (desc->minidump_id)
 		ops = &qcom_pas_minidump_ops;
 
@@ -968,6 +1179,14 @@ static int qcom_pas_probe(struct platform_device *pdev)
 		pas->dtb_firmware_name = dtb_fw_name;
 		pas->dtb_pas_id = desc->dtb_pas_id;
 	}
+	if (secondary_fw_name) {
+		pas->secondary_firmware_name = secondary_fw_name;
+		pas->secondary_pas_id = desc->secondary_pas_id;
+	}
+	if (secondary_dtb_fw_name) {
+		pas->secondary_dtb_firmware_name = secondary_dtb_fw_name;
+		pas->secondary_dtb_pas_id = desc->secondary_dtb_pas_id;
+	}
 	platform_set_drvdata(pdev, pas);
 
 	ret = device_init_wakeup(pas->dev, true);
@@ -1023,6 +1242,10 @@ static int qcom_pas_probe(struct platform_device *pdev)
 	pas->pas_ctx->use_tzmem = desc->needs_tzmem || rproc->has_iommu;
 	if (pas->dtb_pas_id)
 		pas->dtb_pas_ctx->use_tzmem = desc->needs_tzmem || rproc->has_iommu;
+	if (pas->secondary_pas_id)
+		pas->secondary_pas_ctx->use_tzmem = desc->needs_tzmem || rproc->has_iommu;
+	if (pas->secondary_dtb_pas_id)
+		pas->secondary_dtb_pas_ctx->use_tzmem = desc->needs_tzmem || rproc->has_iommu;
 
 	if (desc->early_boot)
 		pas->rproc->state = RPROC_DETACHED;

-- 
2.34.1

