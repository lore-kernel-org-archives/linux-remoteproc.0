Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797536746;
	b=sxRN7C8KkhICzkMLvP6/23ZYo1hV6LdaoHyzDm1xgwTGWFexJC/kmuD71L/mmYAW/Edw
	 U4gqyY3rIRoo5jm6+Il/qizd/Gwrryexo340Vdlxs0No1YL++lDPsG4sq7RtnFtEDDKz/
	 gRGJvVglO9oZEmOVvwoDdfZwJzQP9BuFEn+EMhKcVw8Yr92ZK/eCUlcZLlZPhOGSM6aJZ
	 3OXkWMAsNuwouTJq+h8U9jOgnro57PvBAyYK3no52s+hob+6WPsZKIiX1Yx+XatOsUFXL
	 DL1oVRFDFlsAz+IXCdDQ5xnX/8vjfNNjj8gnhdl/eLHbrbyvebum3Iyxe+EoutZ3xKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797536746;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Kr9SSXAAQqCXv8lQQ5U8c/WWyrD55CccwavyMFVOphs=;
	b=duFPeXBRVIAmaOvMnoir6QoYe4N21rd8dpzsCRElb279daMHvOVwTc121T0WH0t4B+uE
	 tam0lcKWAqbcsFUlxfZ3Qruo8HYNx0FkwAKrfZIgTn39k/d8p49Dr/bkYOjcQomAYbr0q
	 yPSpNSyEbn9kFOoTMyLQR+MLQU7gDb5sZlc/XMQCuebxr6RR6BtjyoxYQtcJfrdt6MXZe
	 IRxKM8EWYb9mWoDf0L3/EWDHoHVTohz1nRcJ7gUV4XJaEmCZ11oJTfqz45NeF+8I3M7z7
	 RP8yxYo4OD9lIwGVOQcs3UGW9QXlDj7e96Gg4zHpZZO0RQZRd9uMKfbqNkWoM2Cdorg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZGBKk4eI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AhHfid8U;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D779606A336
	for <linux-remoteproc@vger.kernel.org>; Thu, 17 Dec 2026 19:45:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D779606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZGBKk4eI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AhHfid8U
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHJb1vC1017856
	for <linux-remoteproc@vger.kernel.org>; Thu, 17 Dec 2026 19:45:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Kr9SSXAAQqCXv8lQQ5U8c/WWyrD55CccwavyMFVOphs=; b=ZGBKk4eIixmCU7Av
	HPPOSuWPIQn/MidgBX9xoC3VtyZAWjqjp2jsFrV9DgRdtUD555SesBY72wO/i6vy
	lCA/ffMLpeOpcA+tyVAIzobq74cq0KR43luZYkaIqhZKKITq/K0ezl42X1WmQeKY
	DKtM4voibxF4Denw+xrq37ytZX/lrr+t0cvhhCw10KVC43KcvOt3ezPafyC8OEjI
	Cc4uOEn/rRrg2wsNaEiF0p9MAjAQ+S246Q+G2VIzCxo442PnVFxBJ+RY6q36iYo+
	iyn5jPGeS5Y57ObzarNxeWfaXvLK2ku8BbSOrWz6YXCwJwXVX8HiURY61LytL56V
	b3dEeg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdceaef7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Thu, 17 Dec 2026 19:45:44 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94b075c37d7so255365585a.2
        for <linux-remoteproc@vger.kernel.org>; Thu, 17 Dec 2026 11:45:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797536743; x=1798141543; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Kr9SSXAAQqCXv8lQQ5U8c/WWyrD55CccwavyMFVOphs=;
        b=AhHfid8UaGZ5pJIcdL1LdiwvZnGpx3aLfGv0knIXxH7TSsbXBgwU6lmxAx662D0F6n
         HsQhWR5EekHtqt7/+KwWa+DZF/km4JI4Yzl7iaUvC7qGcV7ByMJKQ3hjBQgHiexnb1C3
         plIle0KWLBgWsAmV+ZkTs2cEHKfyP5/c/hVZabZy0H457GtHDmOFEZmGuGEfoCOwzgKt
         cUzHRbvQE8GdvQBTT8jyrNhYYH5DolzI8Se7d5Va9C9+SFDLspATYUyDfurlpiSHZ6qh
         y9UeoxqhArnvyuh6tUhuBDvOMvOEXbDSHUeMTpdaJiXlHvhG4U26G9gH2uDsTNroIGxU
         zUEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797536743; x=1798141543;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Kr9SSXAAQqCXv8lQQ5U8c/WWyrD55CccwavyMFVOphs=;
        b=GmkqrKNfXp2Mq58DvCEuGlXUkxqyrUH4jQls7y1MvLJ9orA4swNolejnw89R3vOs9k
         Swj2owEV0ZqxD8FdW13tzVSRYel9gMnsRefbVy35pG9PDpU+q2mHHnFefaw9YEhUEUrg
         vNfoYYHaiJOCOJNHF70DZ8XHsWq7OoXyTAxABT4ojnaf/FlhmoTR2xHdHHMhUfffw9eT
         ynolf+iUGJV7bVK9DVw3rp/cdcxu/6lI0GTDNy0cAVwIhaJdKnSB1oihhfnYq+P6pbFz
         7ovieYXHcZSiQlnqfT1jBVyo8VEU7jv+9kMFk0RyvAxSAtZcPgt9sdDT5NfFha28L9MS
         nk2A==
X-Forwarded-Encrypted: i=1; AL+hErH05y/PxKPQyB8fAz6Z0dzA8UZfkxcMPFIraOCAE8153NFAgx9MujaI+VLoUAqUlD0I0ci01Y88HdNhj0/Pp/PT@vger.kernel.org
X-Gm-Message-State: AB4q+uE9Zg4zGtRzQsw5l3d8UJroOJnmFfb4u1X8ZRJWTTVm0PH9k3X+
	fHtMpfoWVGIKfAJrgDpiQ1muX7ibSxHbZvBBGXicounoZRHO5ZOcevm3M8wKpR8InX620ZBLZyx
	uMsebSHWb+fzVj6CCR2Ncu4oeo6pEAKWaflsQ9dSyS1GNmUXYD2dc9gQerPyQEZq6A71/krNR
X-Gm-Gg: AZFdTZcgs6ASBHSELPWEqPQoRgR3hjJMwj3sfY5qdEpKDMxdBs8UVUmVhpetEqOIQCy
	Gz5X0BDTcSwz1WO8mYR4TkK73PhoUhz0YZ4j4EIi3wTmYbbUTZOmNqlcjAtkF6ZGQ3aSIyEgtp4
	2FW4uMw3vjgimzwJnj84LQn2qqRbDaxp8s5SJytw+GKgbkPbRGlMWN/ctvUONoXKwg0KJSBUybw
	e6Vjd5N1ToVwfcej/Ry6U8DgDmkU122kRYqKOKI1CuMyz7ygWiIEB1I8Khs4knnD9wVM91PrDdJ
	XvcuKTGBnY/OAs0EEHcRK8d9YNVa8Easzy9jVITZQabOFl+Vibl/+PGfv4WaN9N2QotNjUaVY5J
	xL5P4y1nCkOoEVF5rts1BIMXPa3kqixG5v9hd9IKWZLu5CqSTtgMfbhuveY8Yj2MynOtUPxiCje
	0iiB3O7YjTU1L1i1M6YXlZsdRgCBY9zwPqFm4q5clQfOPc3MLaAa+bPi+4nDdR7pDVNuf3+j2r
X-Received: by 2002:a05:620a:a88d:20b0:93f:365b:42bc with SMTP id af79cd13be357-94f125d1caemr378412785a.52.1797536743318;
        Thu, 17 Dec 2026 11:45:43 -0800 (PST)
X-Received: by 2002:a05:620a:a88d:20b0:93f:365b:42bc with SMTP id af79cd13be357-94f125d1caemr378409385a.52.1797536742890;
        Thu, 17 Dec 2026 11:45:42 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c56720cfebsm190620e87.11.2026.12.17.11.45.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:45:41 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 21:45:30 +0200
Subject: [PATCH v2 2/5] arm64: dts: qcom: sdm845: Describe the SLPI fastrpc
 compute banks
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
Message-Id: <20261217-sdm845-slpi-v2-2-f1c3ef227739@oss.qualcomm.com>
References: <20261217-sdm845-slpi-v2-0-f1c3ef227739@oss.qualcomm.com>
In-Reply-To: <20261217-sdm845-slpi-v2-0-f1c3ef227739@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2460;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=dcVZ1dxFnHeREUHTdDMi9qwpf5NPTonHHTh5uSai3k4=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJDvenqg21FV2mtETgrYkCe4MRmu4lFTMS/gLJ
 wye1ob3TSWJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayQ73gAKCRCLPIo+Aiko
 1bc4CACBZkREWAlP9h4Y8cbiQ/4O1bSbFXK8nc/W7rPiuOnI4SEJrJV4qQuP7g00h2oNTOy42hD
 E/sR1TANxR+9PaioIaJd4sYmEatLZnk/2yGwVlY0pSRjgCaihoudNw+jyMmxx27lSQFC2X4IYtt
 CdQpPT7XwT7ZPnIGXrQuykUUDvgLw/k6vvH//3hDyg8tlSfm6jNUtUwBcDgTInxRIZwg2z2iOYM
 PD1P9hsuRxKPA8x9Q5f3YQ77Ssu25ewtJPIzxGKgz27dvLkw65P5cipkNSEGO3auGwZhMl5WG02
 9ff+Pgxap/Pr2BGqd5SsjiHIy8V7ktsLdXkdYJDm8yibX/rY
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=NrhE4MdJ c=1 sm=1 tr=0 ts=6b243be8 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=JfUZoNbBAleZG-fsya8A:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: 12JXpoYYru21qapvieCZUmWPmq_AbGIB
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3OCBTYWx0ZWRfX+1m3ZAugFaAn
 xJ18hIaG041Dv4coV/ONGg/b8U/JolIlCVlixGjGuxhaMc0Rf03x49LgsFcYSGEU1XIfozAD86s
 D1vpRfe9utxsZV9OsuZCmNYn0MMkIzM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3OCBTYWx0ZWRfX2asMpgyWIdLn
 ye6QWHkP9vGnutA3xcd4GYWfVyKpNKH8qu9S1ZjGBIGxjYpBWesDLrXaN0ODktAHtBvtAO9iwlU
 TWn4o6nFEQLNoww5oDSBG4py0Zc1aLc94sZdCmcDyyZFPQ8anlDd6ApaSQecu3zrhJmHgXyc7R3
 90TxfPVceQpsFnIAN69nWIiIpUhYrO2/zYI9NtX7Ss5A3bkfgJot08wM4BrFcGxae7E3O28Fxt8
 vuqxsARVTiWAXE2T1pAriY3Yd2uk9+VFSzfZybkZ+lNbf4yro/aiYYCgFmw2lq9rF7mpuX7xAHy
 ZEZSqIiiXa3HMWwdWcuqo4djWm6qsNovFCspNC896zlXFq48n+R4BaFSSTQ1uSRpKBQQOiZ4a/O
 m8YFL0plMntM4+wN6HrFQbtNrXEo8mdXOd+yvMFIH+xf7y37y8oIUToiEtroImugVLRAUYqUCYs
 Yp8U3GvrCKi213PD/jw==
X-Proofpoint-GUID: 12JXpoYYru21qapvieCZUmWPmq_AbGIB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 clxscore=1015 phishscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170078

The SLPI fastrpc node has a single compute bank with session ID 0 and
no iommus, so its sessions go out on the SLPI's default stream 0x7a0.
That stream is owned by the hypervisor and only reaches memory assigned
to SSC_Q6: any buffer outside the fastrpc reserved pool is a fatal SMMU
fault that resets the SoC.

The SLPI has compute banks on streams 0x7a1-0x7a3, selected by session
IDs 1-3, the same layout as later SoCs. Describe them instead.

The fastrpc driver uses the reserved pool only for session 0, so drop
it together with the VMIDs it was shared with, instead of handing 16 MiB
to the remote VMs for nothing.

This depends on the SMMU driver offsetting the SLPI stream IOVAs.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
Depends on patch 1 ("iommu/arm-smmu-qcom: Offset the SLPI IOVAs on
SDM845 and SM8150"). Please merge this only after it has landed.
---
 arch/arm64/boot/dts/qcom/sdm845.dtsi | 28 +++++++++++++++-------------
 1 file changed, 15 insertions(+), 13 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/sdm845.dtsi b/arch/arm64/boot/dts/qcom/sdm845.dtsi
index c69fe753fabe..564211174bfd 100644
--- a/arch/arm64/boot/dts/qcom/sdm845.dtsi
+++ b/arch/arm64/boot/dts/qcom/sdm845.dtsi
@@ -898,14 +898,6 @@ mdata_mem: mpss-metadata {
 			size = <0 0x4000>;
 			no-map;
 		};
-
-		fastrpc_mem: fastrpc {
-			compatible = "shared-dma-pool";
-			alloc-ranges = <0x0 0x00000000 0x0 0xffffffff>;
-			alignment = <0x0 0x400000>;
-			size = <0x0 0x1000000>;
-			reusable;
-		};
 	};
 
 	adsp_pas: remoteproc-adsp {
@@ -3519,15 +3511,25 @@ fastrpc {
 					qcom,glink-channels = "fastrpcglink-apps-dsp";
 					label = "sdsp";
 					qcom,non-secure-domain;
-					qcom,vmids = <QCOM_SCM_VMID_HLOS QCOM_SCM_VMID_MSS_MSA
-						      QCOM_SCM_VMID_SSC_Q6 QCOM_SCM_VMID_ADSP_Q6>;
-					memory-region = <&fastrpc_mem>;
 					#address-cells = <1>;
 					#size-cells = <0>;
 
-					compute-cb@0 {
+					compute-cb@1 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <0>;
+						reg = <1>;
+						iommus = <&apps_smmu 0x7a1 0x0>;
+					};
+
+					compute-cb@2 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <2>;
+						iommus = <&apps_smmu 0x7a2 0x0>;
+					};
+
+					compute-cb@3 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <3>;
+						iommus = <&apps_smmu 0x7a3 0x0>;
 					};
 				};
 			};

-- 
2.47.3

