Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796639755;
	b=U2+GV7UKjoZssV7KnVDiF+d8kDi+1QsATteappniLV1YG4smo3yq4vGI4MrAAR7Uw9eE
	 CLkhZLEVZ/f2r0lSh/2Ha87EUM2Fp+prfzVJK6qQcE+vYN+jKHQoh53YgHd91UlSP7Sd2
	 0ZBYZmnAakITwIo5yODnOdYMe4Lhz+maxgKtbVnjRcBZKZC+CGt2whf7VJZs6kEilSGtb
	 HqDuOlZYBQpeZ9OR3rtMspkbXg/vI4J9HDXU5TQ0VtsLZLOf3Ip9UTwz3jmOiL8QFqHKg
	 pPWx7jEw+QrxS7DHag4QC+6F6hjeLdr1yVXxm7ReRVrOFtC6M0pk8DqVs7rUGnTX5Qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796639755;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ydYKII7MldxXY0ocYrM86oegU3wstOVIPP5laC6/2dU=;
	b=VzfU3CCBbtN/t8knK31xd58hNzI3wUr+DsTQiZvHUfGvozTHkv4RfWVU1ABnjemTT38d
	 pAkgrvqVxx8dGMEmzQIxy+bLekrMk1yyvD1ggCMB2knNY5bSPkEj6vm9Ih4OqYZgNdOTB
	 LTjwL7PmU0dfdGKjwrcEYEzTPUyv9yhUkKjdxV6sSior99aNrA6fQIyrR0UOv9AHuPVvC
	 TmBP187jvd7quYj/lHEL2UmwxczRGeuDxmJl01dJFvKCMx8mGiyvH0Fuj6FW+NPcnuaDl
	 yc4OlSQZs+ddUyiS0WHFXFrMt98n8UD+jeME1yD3lvq7QvigFpWpTqi4kQ6vnI8Ig7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ot3EuvSc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KgOmnIl1;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE71C606A321
	for <linux-remoteproc@vger.kernel.org>; Mon,  7 Dec 2026 10:35:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE71C606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ot3EuvSc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KgOmnIl1
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AQDYr2404934
	for <linux-remoteproc@vger.kernel.org>; Mon, 7 Dec 2026 10:35:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=ydYKII7MldxXY0ocYrM86o
	egU3wstOVIPP5laC6/2dU=; b=ot3EuvSc1Us2ubwoj7IyUqpoFptdqddL+hXExU
	X4zqH/8cDXIoJRUAO8EUlqfW47A859pjFH67I3N6VPVB0X7jkFykCoTRQNfhX4bH
	TA7ASAWhlfnxbnqfZXiqvKpgaAF/0xsodNHAe6uvQbSuPnX/LziHzeDdXHo0tMzR
	blcmFseK0bp18sVR+sTVtz/2xLx8lQCr1BkIfOlrzjjjXiTe1jRfFmlLAnY15/as
	rykbo8sySdlimK52X75YLpidvvJox0jrUBX1/Q4ZD5763mcTGxpo3OMP9A1SuZSt
	SF7qM8XBE1ij17lPF86S257MSy0ktyfNiQ6N3YZBsFMhJqtg==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdpk0sa71-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Mon, 07 Dec 2026 10:35:54 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b456fee3b2so3176953a91.1
        for <linux-remoteproc@vger.kernel.org>; Mon, 07 Dec 2026 02:35:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796639754; x=1797244554; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ydYKII7MldxXY0ocYrM86oegU3wstOVIPP5laC6/2dU=;
        b=KgOmnIl1vcA+Ku/AUyN0YbpsXz7RSAl+IKcIK4qwcfeM73rJ+TYir7LVXIBX0LkNig
         8Ib3m9dIvgXnSJ9NMykBIwf2/1gl2rR1Gpna54aecryZHvv5I7zfVnnCKAmS3w0w7nWf
         xRyEvVSMUk+EqhpuM1Zo5UvsLrMI+czH/U6SBAgkI8OTvVJiJgaB/PHUj+CqeqvVUlm8
         TDNtQpBXGXt+I5mUvKFQoFTYIZnCq5TfsoP4ZwzGGOeuerh4AR9FBAxViOkfjYi/aY9u
         5sYse5vSwdVZ4jXGMNX3pUlVkKTbjinzNDdOCw9BkSBLetvD7Bg8D+655vWibwy1XW/j
         XRbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796639754; x=1797244554;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ydYKII7MldxXY0ocYrM86oegU3wstOVIPP5laC6/2dU=;
        b=NWt4DPDbSp1MssvNlAvNQYs2tgZzvHnBH1Z6A/o01G+xov8gGfrUE6iCxHBxQ2ce3s
         Az32NA+3EFUtGcM/XfObet9tmHrd8LSoM3CPubBEV/KY7G/WpxpbYgWeV/VBswUqIpoT
         WZ+afFolJNELXjqmVJJX/JBRbMQDXK3fHKzHsNBFA+YNGcMAzBO5n1mKB8Qbd1UaVRcP
         /bO+SUMopeVQXkubn4YPHbAhlKVxaucILJWx6LgDq8ibqpffVaLV5xUry88TI2W93+Qc
         S5MsZj5ERbQnexlN1kItE+tFQ0LJUrSvq3ldojpe/Shr+JfeliYWjowdI4xnAxj9W39c
         St6Q==
X-Forwarded-Encrypted: i=1; AL+hErHdi0qIucBxvABGs5JKsePTsHA5G0B6aeKhGAf9vM7mRGmc3Dfy0gilBPCVKIzEI40O9K0nM6CEszd2kz6YEFYt@vger.kernel.org
X-Gm-Message-State: AB4q+uErg0etU4unGKCezZFCnI5tYtNjzDXRqIPUyPVwiUxKIWMxZe4Y
	t1OqkOnCVobeB4qAa4le1cEMo3phTYLa9NLzQ4yI2sBuNMvaWbhGxe3gCu5yDuKqgmL4LYQaJtR
	jHhqTCCGXYOKvHa6I6ysTF1FkkArM6neDM1fRNfAy6gCyLMWN3wx8pvr3FbJpZA2DtT/hgtrw
X-Gm-Gg: AZFdTZeyTg0zcl3Jzg+3MQu796+LyZ4flGadWJnbJX0s1JYtzo3lWEIdBajopyDHNxp
	5oa5PH+3d52cMuQZM1KP2hWB082bbUw6lKXDZHki5LMivGc4xByHxO1bOXwD/Fu5p0dDJvXZdVb
	DKyAHrUlwp6Fy+CyHMbkwNMHlvmcTICMKAWpnvjMyDLyHBzeML7b3PsjX6j6CaNoycEBgIHUEOV
	W6CQWbSM70ln7/gZs0x69kSUOXOLDAxUIYZMHmvk0Mbt/SvteyPVP7dbe46lm+wI/lpip8cifkP
	EmXQapjz4Kbho7gZx95lGu7n66rlAVFYOVgzQBKQbQeqc6H1sb+d4LIir5JhYze+tbIsZT5mJkx
	LQbgAzByQrydkMoN2TBoUDWtT5t6z+cP7pHnQ8IV4uRUiZxyRcEv36dQ6yhFqZKUc4xpWPuAHh1
	9CS0r2kXNh88DNiUwNFSJCDRxprvUCUtlBmDWcg30MiLWU6iMhEIhaeMk8OYiE
X-Received: by 2002:a17:903:468e:b0:2ef:fb1d:f6ba with SMTP id d9443c01a7336-2f1ba0c8bc6mr86526145ad.14.1796639753496;
        Mon, 07 Dec 2026 02:35:53 -0800 (PST)
X-Received: by 2002:a17:903:468e:b0:2ef:fb1d:f6ba with SMTP id d9443c01a7336-2f1ba0c8bc6mr86525895ad.14.1796639753035;
        Mon, 07 Dec 2026 02:35:53 -0800 (PST)
Received: from hu-ajainp-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7960dc9sm48736065ad.58.2026.12.07.02.35.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 02:35:52 -0800 (PST)
From: Anvesh Jain P <anvesh.p@oss.qualcomm.com>
Subject: [PATCH 0/2] remoteproc: qcom: add secondary GLink edge support
Date: Mon, 07 Dec 2026 16:05:32 +0530
Message-Id: <20261207-glink_support_secondary_channel-v1-0-81c225fc3dc4@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAPSLFmsC/y2O3Y6CMBCFX4X0emsKDC1yte+xMaQ/g9tdaLEDR
 mN8d4t4M8k5+XK+eTDC5JFYVzxYwqsnH0MO5VfB7K8OZ+Te5cwqUcmyrAU/jz7897TOc0xLT2h
 jcDrd+40OOHIQIBtzFA4BWV6ZEw7+9jb8nPZMq/lDu2yzHyLhZc3qZcfYhET6re6KXVxJHqPhH
 21+4j6tiV+BC64doG2cAyP0dyQ6XFY92jhNh3y2faMJ+Vb4pSs0GqMqBaAkiFqAcE1bWVmCat3
 QDqCVGY7W1ez0fL4AbPH0rh0BAAA=
X-Change-ID: 20261130-glink_support_secondary_channel-40465b90de4e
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796639748; l=1704;
 i=anvesh.p@oss.qualcomm.com; s=20260313; h=from:subject:message-id;
 bh=6UqN79udh4B8F4+SaZXyzeYyJzeg360uMppTaMMRsBA=;
 b=UGZVit/L/URqOKr0ls15pPw9LvpAHJiOQQYnnc5WsEk7oxZ13GhKAoZFHGWCuNiPsBUdZ4EnE
 CchLye9To2ODivHhErvoNLMA9+fPvWFJTHtel4xH+EI/mCnMkSOZoLg
X-Developer-Key: i=anvesh.p@oss.qualcomm.com; a=ed25519;
 pk=8o9EG7gkPe2Er9y9UVCx8MTdcFCwU8Pa54hBZPuduXE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMiBTYWx0ZWRfXw9Rr35ENxUfc
 4EDaCICIpGk7KTlsfl8mRAvqlXspbNKDmjntqgiWvF1EdjP68ySFTwwR08kVllkLskyBSi5DU5G
 3r36oKpcE2Sif+rD4BgXBEN/jeoLM1223aVfCRH7oW21k5ZgZ5f3+RIupb0iFY4kzKxkXURaKuY
 r0Z2M5yt8PWyE+397rhYWjKS2QmWJXrJCDbStM+LV31vb+jIr+6mcIdCfsvSrcN9HTJTTYYxE8G
 gvkYKl6pgOXcxX2TYi7zmIF+/J1IZ7Cqe/JcZ1rkVwXSpztKc1fjAoEDhotWZ0/ajkdbsYXlnev
 kFHw+2IZbS7LitM1lOaJhI/KW1VF1W8zpvoemfTPVfqSrcrUnY0VHBB2XRzztHmcT0LpWWx0YZY
 OJiiG17Ami4qEWNQJKkQUGDBiO/u8udrGL3P0+WzGItWjpFIFmnRgDjnEvOzDBSz6pTSLSgCdzH
 k8Gh2e8+6KGT01ZGEPw==
X-Proofpoint-ORIG-GUID: VIwZ13sUoKWnoHix_uOUa8h93gbjuC3H
X-Proofpoint-GUID: VIwZ13sUoKWnoHix_uOUa8h93gbjuC3H
X-Authority-Analysis: v=2.4 cv=SvIFe/O0 c=1 sm=1 tr=0 ts=6b168c0a cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=1lyGIAwXWNzuuY4U80MA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMiBTYWx0ZWRfX8oNRxZtFd589
 5cDpUJMkK+DjdYULjGlyCWqRQ/f/3eu3aWgoMmHVfan9T7hrZZXAQc3gFA6QMyGJVVIH0JawshY
 g95+DavrNUlmvLYOHbLH/q1FjUgTpcg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 priorityscore=1501 adultscore=0
 malwarescore=0 spamscore=0 impostorscore=0 suspectscore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070032

Glymur OOBMSS runs two Zephyr processors, OOB-TEE and OOB-NS, under a
single PAS remoteproc. Each processor exposes its own GLink transport.
The PAS driver currently looks up only the default `glink-edge` node,
so it cannot register the auxiliary processor's edge.

This series adds an optional `glink-edge-secondary` child to the Glymur
OOBMSS binding and a generic helper for registering GLink subdevices by
child-node name. The PAS driver uses the helper to attach the secondary
edge alongside the existing one, while preserving the existing
`glink-edge` API.

The binding reuses the generic GLink edge schema for the secondary
node's transport properties.

---
Anvesh Jain P (2):
      dt-bindings: remoteproc: qcom: glymur: Add secondary GLink edge
      remoteproc: qcom: support named secondary GLink edge

 .../remoteproc/qcom,glymur-oobmss-pas.yaml         | 20 ++++++++++--
 drivers/remoteproc/qcom_common.c                   | 38 +++++++++++++++++-----
 drivers/remoteproc/qcom_common.h                   |  2 ++
 drivers/remoteproc/qcom_q6v5_pas.c                 |  9 +++++
 4 files changed, 57 insertions(+), 12 deletions(-)
---
base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
change-id: 20261130-glink_support_secondary_channel-40465b90de4e
prerequisite-message-id: 20261126-oob-support-glymur-v4-0-ad4ec5dd4b0a@oss.qualcomm.com
prerequisite-patch-id: c5db58e32a1a06a033f49f1f8d8832ea547d0fc4
prerequisite-patch-id: 068357139f2f3cba004884774bbd1ff95aae3a4f
prerequisite-patch-id: 4910ca982a4d29664cc703b6970735e25a06e3ba
prerequisite-patch-id: 1344a9623a44100b40b29f49755e65de5523fcb7

Best regards,
--  
Anvesh Jain P <anvesh.p@oss.qualcomm.com>

