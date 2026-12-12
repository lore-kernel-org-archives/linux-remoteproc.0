Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797117500;
	b=MThQQZGF/13eNhIs/QKDHkERM1F67V6mHn2Qb8Kwpxb1v+6ZXfgqKLtATmap6FXTU7tv
	 asLEl7uqAuiuEjP9kayPYBa9ispHLKAS97yg5rMNfJ8JI/y5OyCSkKyfSBjJsWwyDHehg
	 GkqivUDHiV3bF6BslSJCASpE2ZGWQA9HBWCiNBSyxEeTDv400m8Sd45CGjRsiAXrPzGA+
	 lOrF3ZvCJ0x1AlNMeAnqrycwwA30OFp6Md6Birz7CC6PtX68ICjXKIuPxNyB8lpF6KcVV
	 mMK69pjGJDLNp06+CRX314Zm3JBNK7WsLsFClCCogJpoDOIo9KBhjl/lER7BSxO4mog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797117500;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Qqk0b1WA0wsY4CvxUayIp5m3D7m09Y+/JSBMjOJ7UEk=;
	b=EPdqF4jRkydxf7SRNJwD9Hr1tBezJmgbO4dFJ+H+T2FOH5jTQbyBQq4SdBE+WEunoO4N
	 goyDv9yKS6bx3Bh2q8e7TMdMru0oRbI1a7YPqDTCIrmv8csloAmQViya8njYTi/ueNC2O
	 pSov2O2ijnCqBe+Q2ymf9I0a3sE2adgB7oNO1Io8uWRxB7PKDOUmMW4O3CMGEPnf9z9hY
	 kax/306rMASZ8nC7P/eUVaFuhoH+gDu44+XFdIsg41Yv3t6teOkOzcGYldYlnthQaT/Yn
	 mrG3416YRhKHTh03dXFbR2BQUKfc5BxLZHlaLAXRBgXahTNXXPTQTXIMQjhMwylX6iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZlXxUlni;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eeKfvOIS;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEC36606A680
	for <linux-remoteproc@vger.kernel.org>; Sat, 12 Dec 2026 23:18:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEC36606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZlXxUlni;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eeKfvOIS
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIavJN3696573
	for <linux-remoteproc@vger.kernel.org>; Sat, 12 Dec 2026 23:18:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Qqk0b1WA0wsY4CvxUayIp5m3D7m09Y+/JSBMjOJ7UEk=; b=ZlXxUlnipGE+6lK/
	PMG+aj1O0Gffh6SIsQMvjMpcsx1jRro4D+qCTd75otKYLF5/gaC/fJtge+f2Mkvl
	zGQPTPWdqEpPKI/GGOtbKn0sVtORdq+Erp3W93nA5bRvmnCZ8XIqO+ddomdFBytp
	gsgwuGKJ/oSAlXoAcpSNVvGeTPeYE8qgO5fE8r5ldRpHE5+8KSczO0JZDxo3i1/2
	ACSmrzWm8AuCOA0T64/1Fhn6wYSJBdSkNSVdO2yfhYUv8APEXR2ORpxzHSTBO1N+
	mDhFywVg9Rp/X7uYwBBTOhBdNlmy73qcFYPzWiEnQ66ZxmPEBS0XxXq0+1uiSw0M
	L79rFQ==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgygt9nqv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Sat, 12 Dec 2026 23:18:19 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-921e4a71d6cso40672196d6.2
        for <linux-remoteproc@vger.kernel.org>; Sat, 12 Dec 2026 15:18:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797117498; x=1797722298; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Qqk0b1WA0wsY4CvxUayIp5m3D7m09Y+/JSBMjOJ7UEk=;
        b=eeKfvOIS4o91K3bPoGrXq7lvsHh8lwHTVaXH8GRte4HTRZvY1/RH8kJkfE0zUUSqLY
         4dIvKwsegK/LdJEMRNUKNLqFrBh4HGBSqXoN7yplb2il7YCtigJN1sfQvpFiE3Z0D7jC
         Cqr6zQqkBRTE2p6uQRA9lTnnuIT5CysibgVayGXcyo446gbUaKMSLLtUJ/R6KuY429y8
         S1bK/JVkF09kzIw4WtPSOsJwn2ddzvcDHmaPz52bqHAEezG1SKVW8P6gWWeCHEipH9hC
         mAi3txSBlALSXXmDsrY6770SfVBWwA2HDXXbJJ9KiTTaxgl27gZiG2lXEGnrU6wQtLvO
         tjbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797117498; x=1797722298;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qqk0b1WA0wsY4CvxUayIp5m3D7m09Y+/JSBMjOJ7UEk=;
        b=UXisa5BCtll7vAzsF63Dn4dVihsSEUmcCUbGw5hkJq5C+SHyOV+tKZPKyyQpb2+efe
         F+drlOoZBMT9pjp/O9R9m8Ycpf9z1MMLTyIdZFt9hqzAK1GWsmuilZiIHVq8G4UzNylY
         mUT0H7j4NZ0zjeIi7Jk+UAf4xhIIxMlNowb4hSCntbFyvl+BE1VYdPXUr+EknPp6u4iL
         axYMx5J8ZiJumpB8gWgZzcLQrgavnKQLwyddJ+9HluEpfpIDckJ6rEnoXmIeoqbnORnU
         +tuhOhiBhs++6l9VqRWjFYHiMYz1NyfaEbCr+rhBUvjBg7HcZcjJ97Z3BulOJu4GVcpR
         4NOg==
X-Forwarded-Encrypted: i=1; AL+hErHf0ugQ1qCIoBx0XRYU0cWNlnZGonOvSmNe/WOyTS9jcWJa4uI9dvWIoZ5ieaWyUUodvYh/eY9WZBptNX2FTbS5@vger.kernel.org
X-Gm-Message-State: APuU4Z8LwDXUgDGtumQyBnGtmKDUkI5V6DeWBUm7h3c4wDoLG6GUsvIO
	xUsspLQ8sDLfMSAOs07RmJJ+ST8184OHLFCxIB3Vc7wvPpk2kQ/CummaZkxCpqAaIxYIoMkSpLM
	PePJKzMv+KlpLisgfLuVOM7wP22u5ESBeTvXT7l86lsGxkxUAp/iik+sgmmIjuGop7rcpf3BB
X-Gm-Gg: AZFdTZc1OQEnPGADnahYxeLqVjbmY1/rBiWViuSGhFTWKAZoG0jpG584GNpRpoFbVki
	KUI8aDt7Ixem4K2N5o3dEH5MZQdvrWhY/G9ikwv2CYAi6az1vFkysqCj63hfF7mg5LB+UDu/bGH
	KZeCzHhaLl5+ybtWbZ79u+AejOfZnBtmgxzPa9JgWNfv9JHm06qXtWxIHArkQ05Zl481tNlmCqn
	2SafsFJvNbt7Ph78tWZs7G3i+w1WUqe9NNmT2yt7nEUmXCTtItTaAB5T7DlnunlPW2RQp+IuLkl
	Ml8vGM90udkRxIBkAJ6TxEEaW9Lq6u8/z6QC0oT6sCqg77K46n/kVH9MBGmqQhJEiLctB4QcQrv
	1IqjTU1+ekusYXRb42GsEVnnWxDJZlpx8T7GbC7/YxRgDM/o421tOO6L4nHzKYoi5Ak+rilD+JS
	NRORJU0itL9IpztWaQ+7Qg/Xzyg+YyDRbv0a3T/aBoGInzyAYeCcwxKnwjGL7y6Q==
X-Received: by 2002:a05:622a:1b8d:b0:534:8eb0:3158 with SMTP id d75a77b69052e-55eab4d1ecemr39004541cf.5.1797117498347;
        Sat, 12 Dec 2026 15:18:18 -0800 (PST)
X-Received: by 2002:a05:622a:1b8d:b0:534:8eb0:3158 with SMTP id d75a77b69052e-55eab4d1ecemr39004001cf.5.1797117497879;
        Sat, 12 Dec 2026 15:18:17 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51afaaa36sm369124e87.43.2026.12.12.15.18.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 15:18:14 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Jassi Brar <jassisinghbrar@gmail.com>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        Krishna Manikandan <quic_mkrishn@quicinc.com>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Kees Cook <kees@kernel.org>,
        Tony Luck <tony.luck@intel.com>,
        "Guilherme G. Piccoli" <gpiccoli@igalia.com>,
        Muzaffer Kadir <muzafferkadir@mainlining.org>
Cc: David Heidelberg <david@ixit.cz>, phone-devel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-clk@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-remoteproc@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: Re: [PATCH v9 0/8] Add Initial Support For MSM8952, Add General Mobile Shamrock
Date: Sun, 13 Dec 2026 01:17:40 +0200
Message-ID: <179711279315.3092400.272934749394255256.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201-msm8952-initial-support-v9-0-06eea7c97f69@mainlining.org>
References: <20261201-msm8952-initial-support-v9-0-06eea7c97f69@mainlining.org>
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
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=FayiV5+6 c=1 sm=1 tr=0 ts=6b1dd63b cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=e5mUnYsNAAAA:8
 a=wl9-AYqYUya4xyHZhrgA:9 a=QEXdDO2ut3YA:10 a=1HOtulTD9v-eNWfpl4qZ:22
 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX9z/kBraQPXd5
 CmXc3mcESQMo5Bh98zeLF/F1Oo2R248pAD0OQv6yWj0KrSFYE2c3Wo0HgDfzbJMrllAaYoRXNzo
 lNHW8NDA2DMpncUdHegI3fBykhdNEoSQOI1cGPltYkgyXlLTsKZIS17MPTon/hv/5wVDRfjcdzx
 ti1ifUmDqnE82QDd5ENqhH0fYH3o+a0IFLo1lESyf17mDbK6lA5ydsxHtbebmGMffglNG7YwPI2
 HiEDlRaat4EvfTf4AmwBzxerBaNHRpOUgzs4DjD2+g51/gAxHnfGa/V+r72HCE7S0bPjpoOfvv3
 5NbAMiokuG9S4ARDmG4y+q8qVm3Evl+ADx6Vu0rDdp8r+abjzi659CTcacEXLp18m1nNHyJ9xXD
 Go9qND8nt/hamN1y/FVZ8MLsCC6IimMQEDLDLMf9a2/WQMhI0MVsP3quOwL3++R0HAzprpKCpE4
 WVeZeLqo6NVzIYv70ZA==
X-Proofpoint-ORIG-GUID: L9FwQkl6aBlFQmhbuKPwQayakY_B6g77
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX/OAsoe8zC3Vh
 Pj1TzsYpIvArcdqD16QqmAHc7IXwR5xjLVUvygpy+cnHc5kyGz9eoGTpNUzKdb0b6lohF/8Zjk4
 fEkz4UoJEw/WO5uSaY1+B55g4mTO0YM=
X-Proofpoint-GUID: L9FwQkl6aBlFQmhbuKPwQayakY_B6g77
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 spamscore=0 clxscore=1011 suspectscore=0
 adultscore=0 bulkscore=0 phishscore=0 malwarescore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120092

On Tue, 01 Dec 2026 22:43:42 +0300, Muzaffer Kadir wrote:
> MSM8952 is a SoC with 8 core cpu and Adreno 405 gpu.
> 
> Ported without uart connection. ramoops and usb
> mainly used to debug.
> USB is not enabled in this series because it
> depends on the not yet upstreamed (and not developed by me)
> pmi8950_smbcharger.
> 
> [...]

Applied to msm-next, thanks!

[5/8] dt-bindings: display: msm: dsi-controller-main: Add MSM8952 compatible
      https://gitlab.freedesktop.org/lumag/msm/-/commit/203c14dbcfc1

Best regards,
-- 
With best wishes
Dmitry


