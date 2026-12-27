Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798360307;
	b=eAkOtX8Ty/FAIdZ1WFTsqeeLqEk/v/FAi5e5uMLzLC3XqYAMyEx/MyHzH3PzC2TGywzJ
	 B/AazjcrGa/WY+axaE3iuWWlbF5pS9FrRef15fNtDPDH80/OV1ihDhrcqqLjbgxhbCBsX
	 fZGDedT7dDAnKpcuFKLyKgby2bbxfkVOfNQA7KiqRWGscLcultNVuaKFMZtkrZoK+82PX
	 AUrSe7sJotKIofoL9r25QSKY3xRlpGn1Vpme/O1+ltFRLe2bhFwkyKt8RhXGtHK/iiSpJ
	 FaoIe86WXt4WKx+vtlvWS9ETGtgPF4clf3emag+wCqQnmBhBJuv4S0i6yl+aYm+LQVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798360307;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=frQrnIcf5EERAEyz7OFgPyGloSTNSZ+cbKDSTlGmfY0=;
	b=E0tbtdCZoOvMqR3a57ovFlTn8u60W/NvpN45Uik2DdzxEiNzehhe7ZOs86PGIJDlJ9IP
	 igd/qQyMde3C3kVZZ2mQcQWHHr4WlFh6bq+rCtPVmfHZTZ47bcc3YBGZdj4nyVZTvR7mo
	 nZbs8K/WPN9bKjzmSQxayjvsWo/QeLwp4TIO7xOQMD14qzlhA7MZVJfHSHRpHy83Dy7Sz
	 fA67AbeO2AEWsdI4Ja8FMF4j8lYE5gCleddeeKx1UOCXXeTXI8dAJdgtQsbXB+2lpsh1p
	 pHyRl2iDRuAR4oZPK6qj5VRlanskv4UTdXo6lF6YpDDTz5X9GqUr57wpbtXys/dO6uA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=g3DGWQbr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CVQKa5fi;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEAC0606A320
	for <linux-remoteproc@vger.kernel.org>; Sun, 27 Dec 2026 08:31:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEAC0606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=g3DGWQbr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CVQKa5fi
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BR7vG782713291
	for <linux-remoteproc@vger.kernel.org>; Sun, 27 Dec 2026 08:31:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	frQrnIcf5EERAEyz7OFgPyGloSTNSZ+cbKDSTlGmfY0=; b=g3DGWQbrdPLxI7vH
	Kw5MQzddTDq29NhZVWo8zQFGbXFa01XcgSS3GI/mPya8ARiYhPejcAC5iG0eA/YO
	EnGSu3SIQJXuHbnI9+wuarGLNnJEpiaNHDLg84Hh6p77IunMIquR7Y+kdUALR6Xr
	e/u8BkzZECPYsjzWWHl1s5tqhqTfM0ZR6rW73BwCjlbYZ62VyC2Yxf5sUW9IsxkF
	ZGLUqiGeO3oYIfrs4dpnjRxW9FBqm4QnlvhImErBwTdYEu26y9szU8B2iA9wfMQG
	auKXG/VMYTmRi3di5gKZGgYq7gEjWcY7UJ+UK1wbFZLYN1XXoZUiW44ow3nR3KWC
	DYtuNQ==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt6v9t10g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Sun, 27 Dec 2026 08:31:46 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-9247a9ee905so76105556d6.1
        for <linux-remoteproc@vger.kernel.org>; Sun, 27 Dec 2026 00:31:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798360305; x=1798965105; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=frQrnIcf5EERAEyz7OFgPyGloSTNSZ+cbKDSTlGmfY0=;
        b=CVQKa5fia+UFAHgTu2F1dlgwwYiJrEmGmnWKFsnLLQfhB697lAqKMhpVip4iAxmByh
         Wsj3085QsH81Ie4iYKwQ+87WS5lsoMiPIJfD6CrEz96+zGZ1HB0Qx4pFaZ2rme2JRZLG
         61cEVHHTzSnGGr5CyaNfRT1BtlxC4C+s3IY8WxmvrRIqWoJNHw5iQcEkWuG04Ga7oqzX
         b9p+sJZsNmIRmM8wKpFX0el2lSjhrOUMSfyyv0dmKltxK64y+1xqhlUSZbtVbNjxTj+u
         elKn55P+Gw0wqQbAkrs3A7kAwXyTQA1bVFxqgqNuPTCwjAISvyvq+558qZm2Hl4vlBZL
         a2SA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798360305; x=1798965105;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=frQrnIcf5EERAEyz7OFgPyGloSTNSZ+cbKDSTlGmfY0=;
        b=Esngpjgv+uEBandOAzlUGtjPDBdaWK4iwVQDU/sHwF/satS5J1wBPD4R3O+Kgi9Tvg
         sVj0NxHrCQhER0ma9KHoUb21YoOnZ6LZw0x45N1aFd98cBQ7z/bEdOWbJsX5Dqz3CsmD
         kZvnOykQPE+NZuKk7HJD50MojwnraRkEuwRn5E0NMzaHwAZlRFU7Qq5JEs8c0yScykcB
         iY8p/VFy7fY61sn4+RuA/jHP5fGAT3GxkWSpO/i/yPmJCFST+x4s03ed79dYIGSyr9O4
         tlB298Qy22TDqCM94oCxq3cWchKRdCUEUyzTRMGzKK4J8f8f7kJ0cEWsY80uWE4unau6
         wavA==
X-Forwarded-Encrypted: i=1; AL+hErE9UQbZ7/qkdd/hqE8btp9UGNppvDnkZeQ49nvcHWX6WTbXwbhI1K9LY4N8dTypxd4Oblq41MCJgWkuhlL46/a9@vger.kernel.org
X-Gm-Message-State: AB4q+uEFXPOuPAFjga0gK7g2p3LAMERAuUAAplUjI9vYzfr5UbFhHzCU
	mHJmWE5+/FWA8eBqRBzND6/CjeeRsqwmlJEEloXYeOFZf18MguIGGrbmfkjD+c48WcbfKRcCKLH
	cmIjD94tJtneqUidvZ2OPt6olUgjf66jPbL4zR6lw4Bzq7WLQjF1WCRNEajgZIX49Pj5mrzi/
X-Gm-Gg: AZFdTZe/95GzWI45lATv6eG0tcPaUkMECMF9js+Ij4q5qoNdVy0tDxaAV7c9mewDTIW
	J1XhvVHt8m1uPknmGoN55BItTj2Wvxx+BktPsmESVN5qd8ic/MuCC6IHF25CL5L59npFmMWf6cK
	FPgTLI2gUAIHOBFxe2SpSWuzoJXBDOInWewivhe9dSjolwkGNYhpesgeb5CvdMNQlIJ02oEfijK
	MU9cO+Qw3kUMglkBDNNmdZJ+mxWpDvzFrskeFT0dj5AmgecEAtxKdJs09p6fOXQkHHkVtkfW3Xn
	AJhTKIlRrwLrplIEH40+6kWABeVH+Ea2JyD2ehaMV25slsoCvQU5GARtl1JQsqWtjyXRiL2Ld4u
	xv6HVHEdiGkXycdWI6hhY/0+Dcwfin5dmzVAFGbVZfb1Zj7yshW3DtlEW4lo7gnWLscHTqa53Sa
	WkQ0RoqSGFdcVRPa556tYnSn94I/85nh027B5TaU84loWvc3nYaciGJZOqHsUY/t8cGeiQSvBn
X-Received: by 2002:a05:620a:7101:b0:94f:9842:1cf8 with SMTP id af79cd13be357-95627d161bdmr2767901585a.11.1798360304991;
        Sun, 27 Dec 2026 00:31:44 -0800 (PST)
X-Received: by 2002:a05:620a:7101:b0:94f:9842:1cf8 with SMTP id af79cd13be357-95627d161bdmr2767898285a.11.1798360304499;
        Sun, 27 Dec 2026 00:31:44 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c7ea2cdb19sm10231521fa.23.2026.12.27.00.31.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 00:31:34 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 27 Dec 2026 10:31:19 +0200
Subject: [PATCH v3 1/5] iommu/arm-smmu-qcom: Offset the SLPI IOVAs on
 SDM845 and SM8150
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
Message-Id: <20261227-sdm845-slpi-v3-1-7c8e1e575302@oss.qualcomm.com>
References: <20261227-sdm845-slpi-v3-0-7c8e1e575302@oss.qualcomm.com>
In-Reply-To: <20261227-sdm845-slpi-v3-0-7c8e1e575302@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Bhupesh Sharma <bhupesh.sharma@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, iommu@lists.linux.dev,
        linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        devicetree@vger.kernel.org, linux-remoteproc@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=10230;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=eaot4tE+iChRMjLMsryfeupg9rNp9LNMVPej9F44hoY=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMMzdEP3G/MmfnuYlb4rT3RgpjzgsDt0wUu2vt
 +9vLfh+et6JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazDM3QAKCRCLPIo+Aiko
 1biqB/wNY8lIKsfv/6iTYQKYZr2KnYlc7cc7VldleDXZN/HpZUdaIDvQdvka+2UTkxy9eyuj6XJ
 G3UTXq2/ujo9JlAORocCm9f2ceBivjmEH0SVl4m/dWaNCfAjO0Mtha8fHCnmKAXmrNx5RVi0KCj
 LBHON2t0YQj8yDMr1fqnMTcDmsKIDsNcarQDTHL11c726bY45PZoM7Glnni0lKbPPxkONWTWA70
 sDcE4TRNwwJIitxuJydH7j6whPqQvBSOWEpHPwNfqMKgNvO4bYO7D7vbfWkGpjqMN8H4+zGbNO3
 VT8u34ln1MdCEYV6DtFFrdEE8hTVqnpTYlSO+g5sQ4RW5LXH
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=BKgmP1QG c=1 sm=1 tr=0 ts=6b30ccf2 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=LB4dQSuzGSOjdfggkLcA:9 a=QEXdDO2ut3YA:10 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-ORIG-GUID: ZMAmdKbdQMPMPQ43_RxOAbB1ut4OlYli
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDAzMyBTYWx0ZWRfX3KIJRM3aEHEp
 mTNKd1pyAd7aIYDNLCxVWiQVJdrQKCMmO4wlAdRzFBJwPlvLHGFzG5LBa9H4j9OSQnVYQTWKh9q
 7FYw1YD6r4CELl8WKZgjfnV/hMexDP5gqozP/xuwb3w4LlHRhFp/on5g2rbXidvwF7wzbUpkKON
 jjzLzyP4aZRVyHZb9ZISCSzxa1371Qe9HCs0jrkUSgIm6o9OjVpIzlACmCU68CHDrhhfCQYNQ8C
 FXmj9EZbl6hgoeaGWdHrIAjlxRjGGJaZdmyzuLuykgbL4C4fGdAPGP9GU8Rhft+I4v4jfn97eZl
 GcAaGQztuMphJUD/XMTIJ59YruJEZt4h8H5BXJjULMKR12Qq2Bc0aWDO7vDsCt5jvlYK9zgdGtR
 JJLUS+0cIWwkKdYaH3J0Kw1fQx97HNqL3oMp9qFtn2+Vf7IeHYEWuw85UwavC1r9gxNApXec0gt
 sSr4gNS1QX6/4xkUZfg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDAzMyBTYWx0ZWRfXy+4iUWPHDYn2
 HXIU79Hv2n9qrG1OjKa3VJHGgpiwWBT1GhX6GpPu3Jk3POVsNqCohZwDgYIfYQpS3Qj5faeZQCY
 FCgop5+S8ULKkJGTfnbVREfrBprfmk4=
X-Proofpoint-GUID: ZMAmdKbdQMPMPQ43_RxOAbB1ut4OlYli
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 lowpriorityscore=0 impostorscore=0 suspectscore=0
 clxscore=1015 malwarescore=0 bulkscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270033

On SDM845 and SM8150 the SLPI picks the SMMU stream of a fastrpc session
from address bits 32-33, like the other DSPs, but unlike them it doesn't
strip those bits from the address it emits. The fastrpc driver maps the
session buffers below 4G and hands them to the DSP with the session ID
in bits 32 and up, so the SMMU looks them up at an address that has no
mapping, and every access from a translated SLPI session faults.

Give the domains of those streams an IOVA offset matching the bits the
SLPI leaves in place, and apply it whenever the page tables are used.
The DMA API keeps allocating ordinary IOVAs, while the mappings land at
the addresses the SLPI actually emits. The offset comes from a new
implementation hook, set when the domain is initialised, and a device
needing a different offset can't attach to the domain.

The offset comes from the session bits of the stream ID, so the SLPI
firmware stream (0x7a0 on SDM845, 0x5a0 on SM8150) gets none: if it is
ever managed by Linux rather than by the hypervisor, its domain behaves
as before.

SC8180X uses the SM8150 SLPI streams but strips the bits, so it keeps
the plain SMMU-500 data.

Fixes: 81729330a70a ("arm64: dts: qcom: sm8150: Add fastrpc nodes")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c | 31 +++++++++++++++++++++++++++-
 drivers/iommu/arm/arm-smmu/arm-smmu-qcom.h |  2 ++
 drivers/iommu/arm/arm-smmu/arm-smmu.c      | 33 ++++++++++++++++++++++--------
 drivers/iommu/arm/arm-smmu/arm-smmu.h      |  2 ++
 4 files changed, 59 insertions(+), 9 deletions(-)

diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
index 583bd58fc7b5..0d17910707b0 100644
--- a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
+++ b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
@@ -454,6 +454,23 @@ static const char * const qcom_smmu_500_tlbival_errata[] = {
 	NULL,
 };
 
+static u64 qcom_smmu_slpi_iova_offset(struct arm_smmu_device *smmu,
+				      struct device *dev)
+{
+	struct qcom_smmu *qsmmu = to_qcom_smmu(smmu);
+	struct iommu_fwspec *fwspec = dev_iommu_fwspec_get(dev);
+	u16 sid;
+
+	if (!qsmmu->data->slpi_sid || !fwspec || !fwspec->num_ids)
+		return 0;
+
+	sid = FIELD_GET(ARM_SMMU_SMR_ID, fwspec->ids[0]);
+	if ((sid & ~0x3) != qsmmu->data->slpi_sid)
+		return 0;
+
+	return (u64)(sid & 0x3) << 32;
+}
+
 static int qcom_smmu_init_context(struct arm_smmu_domain *smmu_domain,
 		struct io_pgtable_cfg *pgtbl_cfg, struct device *dev)
 {
@@ -691,6 +708,7 @@ static const struct arm_smmu_impl qcom_smmu_v2_impl = {
 
 static const struct arm_smmu_impl qcom_smmu_500_impl = {
 	.init_context = qcom_smmu_init_context,
+	.iova_offset = qcom_smmu_slpi_iova_offset,
 	.cfg_probe = qcom_smmu_cfg_probe,
 	.def_domain_type = qcom_smmu_def_domain_type,
 	.reset = arm_mmu500_reset,
@@ -704,6 +722,7 @@ static const struct arm_smmu_impl qcom_smmu_500_impl = {
 
 static const struct arm_smmu_impl sdm845_smmu_500_impl = {
 	.init_context = qcom_smmu_init_context,
+	.iova_offset = qcom_smmu_slpi_iova_offset,
 	.cfg_probe = qcom_smmu_cfg_probe,
 	.def_domain_type = qcom_smmu_def_domain_type,
 	.reset = qcom_sdm845_smmu500_reset,
@@ -809,6 +828,7 @@ static const struct qcom_smmu_match_data qcom_smmu_v2_data = {
 
 static const struct qcom_smmu_match_data sdm845_smmu_500_data = {
 	.impl = &sdm845_smmu_500_impl,
+	.slpi_sid = 0x7a0,
 	/*
 	 * No need for adreno impl here. On sdm845 the Adreno SMMU is handled
 	 * by the separate sdm845-smmu-v2 device.
@@ -824,6 +844,15 @@ static const struct qcom_smmu_match_data qcom_smmu_500_impl0_data = {
 	.icc_init = qcom_adreno_smmu_icc_init,
 };
 
+static const struct qcom_smmu_match_data sm8150_smmu_500_data = {
+	.impl = &qcom_smmu_500_impl,
+	.adreno_impl = &qcom_adreno_smmu_500_impl,
+	.cfg = &qcom_smmu_impl0_cfg,
+	.client_match = qcom_smmu_actlr_client_of_match,
+	.slpi_sid = 0x5a0,
+	.icc_init = qcom_adreno_smmu_icc_init,
+};
+
 /*
  * Do not add any more qcom,SOC-smmu-500 entries to this list, unless they need
  * special handling and can not be covered by the qcom,smmu-500 entry.
@@ -849,7 +878,7 @@ static const struct of_device_id __maybe_unused qcom_smmu_impl_of_match[] = {
 	{ .compatible = "qcom,sm6375-smmu-v2", .data = &qcom_smmu_v2_data },
 	{ .compatible = "qcom,sm6375-smmu-500", .data = &qcom_smmu_500_impl0_data },
 	{ .compatible = "qcom,sm7150-smmu-v2", .data = &qcom_smmu_v2_data },
-	{ .compatible = "qcom,sm8150-smmu-500", .data = &qcom_smmu_500_impl0_data },
+	{ .compatible = "qcom,sm8150-smmu-500", .data = &sm8150_smmu_500_data },
 	{ .compatible = "qcom,sm8250-smmu-500", .data = &qcom_smmu_500_impl0_data },
 	{ .compatible = "qcom,sm8350-smmu-500", .data = &qcom_smmu_500_impl0_data },
 	{ .compatible = "qcom,sm8450-smmu-500", .data = &qcom_smmu_500_impl0_data },
diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.h b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.h
index 12c3eda780dc..880ebec7438a 100644
--- a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.h
+++ b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.h
@@ -32,6 +32,8 @@ struct qcom_smmu_match_data {
 	const struct arm_smmu_impl *impl;
 	const struct arm_smmu_impl *adreno_impl;
 	const struct of_device_id * const client_match;
+	/* SLPI SID base; the SLPI leaves the session (SID bits 0-1) in address bits 32-33 */
+	u16 slpi_sid;
 	int (*icc_init)(struct arm_smmu_device *smmu);
 };
 
diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu.c b/drivers/iommu/arm/arm-smmu/arm-smmu.c
index d233781dfa22..4164ea25de98 100644
--- a/drivers/iommu/arm/arm-smmu/arm-smmu.c
+++ b/drivers/iommu/arm/arm-smmu/arm-smmu.c
@@ -672,6 +672,14 @@ static int arm_smmu_alloc_context_bank(struct arm_smmu_domain *smmu_domain,
 	return __arm_smmu_alloc_bitmap(smmu->context_map, start, smmu->num_context_banks);
 }
 
+static u64 arm_smmu_iova_offset(struct arm_smmu_device *smmu, struct device *dev)
+{
+	if (smmu->impl && smmu->impl->iova_offset)
+		return smmu->impl->iova_offset(smmu, dev);
+
+	return 0;
+}
+
 static int arm_smmu_init_domain_context(struct arm_smmu_domain *smmu_domain,
 					struct arm_smmu_device *smmu,
 					struct device *dev)
@@ -790,6 +798,7 @@ static int arm_smmu_init_domain_context(struct arm_smmu_domain *smmu_domain,
 	}
 
 	smmu_domain->smmu = smmu;
+	smmu_domain->iova_offset = arm_smmu_iova_offset(smmu, dev);
 
 	cfg->cbndx = ret;
 	if (smmu->version < ARM_SMMU_V2) {
@@ -835,7 +844,8 @@ static int arm_smmu_init_domain_context(struct arm_smmu_domain *smmu_domain,
 		domain->geometry.aperture_start = ~0UL << ias;
 		domain->geometry.aperture_end = ~0UL;
 	} else {
-		domain->geometry.aperture_end = (1UL << ias) - 1;
+		domain->geometry.aperture_end = (1UL << ias) - 1 -
+						smmu_domain->iova_offset;
 	}
 
 	domain->geometry.force_aperture = true;
@@ -1197,7 +1207,8 @@ static int arm_smmu_attach_dev(struct iommu_domain *domain, struct device *dev,
 	 * Sanity check the domain. We don't support domains across
 	 * different SMMUs.
 	 */
-	if (smmu_domain->smmu != smmu) {
+	if (smmu_domain->smmu != smmu ||
+	    smmu_domain->iova_offset != arm_smmu_iova_offset(smmu, dev)) {
 		ret = -EINVAL;
 		goto rpm_put;
 	}
@@ -1267,15 +1278,17 @@ static int arm_smmu_map_pages(struct iommu_domain *domain, unsigned long iova,
 			      phys_addr_t paddr, size_t pgsize, size_t pgcount,
 			      int prot, gfp_t gfp, size_t *mapped)
 {
-	struct io_pgtable_ops *ops = to_smmu_domain(domain)->pgtbl_ops;
-	struct arm_smmu_device *smmu = to_smmu_domain(domain)->smmu;
+	struct arm_smmu_domain *smmu_domain = to_smmu_domain(domain);
+	struct io_pgtable_ops *ops = smmu_domain->pgtbl_ops;
+	struct arm_smmu_device *smmu = smmu_domain->smmu;
 	int ret;
 
 	if (!ops)
 		return -ENODEV;
 
 	arm_smmu_rpm_get(smmu);
-	ret = ops->map_pages(ops, iova, paddr, pgsize, pgcount, prot, gfp, mapped);
+	ret = ops->map_pages(ops, iova + smmu_domain->iova_offset, paddr, pgsize,
+			     pgcount, prot, gfp, mapped);
 	arm_smmu_rpm_put(smmu);
 
 	return ret;
@@ -1285,15 +1298,17 @@ static size_t arm_smmu_unmap_pages(struct iommu_domain *domain, unsigned long io
 				   size_t pgsize, size_t pgcount,
 				   struct iommu_iotlb_gather *iotlb_gather)
 {
-	struct io_pgtable_ops *ops = to_smmu_domain(domain)->pgtbl_ops;
-	struct arm_smmu_device *smmu = to_smmu_domain(domain)->smmu;
+	struct arm_smmu_domain *smmu_domain = to_smmu_domain(domain);
+	struct io_pgtable_ops *ops = smmu_domain->pgtbl_ops;
+	struct arm_smmu_device *smmu = smmu_domain->smmu;
 	size_t ret;
 
 	if (!ops)
 		return 0;
 
 	arm_smmu_rpm_get(smmu);
-	ret = ops->unmap_pages(ops, iova, pgsize, pgcount, iotlb_gather);
+	ret = ops->unmap_pages(ops, iova + smmu_domain->iova_offset, pgsize,
+			       pgcount, iotlb_gather);
 	arm_smmu_rpm_put(smmu);
 
 	return ret;
@@ -1390,6 +1405,8 @@ static phys_addr_t arm_smmu_iova_to_phys(struct iommu_domain *domain,
 	if (!ops)
 		return 0;
 
+	iova += smmu_domain->iova_offset;
+
 	if (smmu_domain->smmu->features & ARM_SMMU_FEAT_TRANS_OPS &&
 			smmu_domain->stage == ARM_SMMU_DOMAIN_S1)
 		return arm_smmu_iova_to_phys_hard(domain, iova);
diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu.h b/drivers/iommu/arm/arm-smmu/arm-smmu.h
index b9d0cbb94b63..e8f168dccace 100644
--- a/drivers/iommu/arm/arm-smmu/arm-smmu.h
+++ b/drivers/iommu/arm/arm-smmu/arm-smmu.h
@@ -380,6 +380,7 @@ struct arm_smmu_domain {
 	struct arm_smmu_device		*smmu;
 	struct io_pgtable_ops		*pgtbl_ops;
 	unsigned long			pgtbl_quirks;
+	u64				iova_offset;
 	const struct iommu_flush_ops	*flush_ops;
 	struct arm_smmu_cfg		cfg;
 	enum arm_smmu_domain_stage	stage;
@@ -444,6 +445,7 @@ struct arm_smmu_impl {
 	int (*reset)(struct arm_smmu_device *smmu);
 	int (*init_context)(struct arm_smmu_domain *smmu_domain,
 			struct io_pgtable_cfg *cfg, struct device *dev);
+	u64 (*iova_offset)(struct arm_smmu_device *smmu, struct device *dev);
 	void (*tlb_sync)(struct arm_smmu_device *smmu, int page, int sync,
 			 int status);
 	int (*def_domain_type)(struct device *dev);

-- 
2.47.3

