Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796990204;
	b=wusPSom0MHxHD2qXs5Wu1kom+gQwWoM+g93Es8hoUNeAXBY4sh40j1pGRQfJp2BFHxCX
	 AkymFGaKoRU2z6JZRB3ozUFQiCbCUeYfy5Aobx+Qq8ETkfiJ5zzTg/7LFxcUI4hrAdHiP
	 4Omg4NV+wt4RGtxXGsTWo+YsCOLMuqpPhrYMZycxAVSHpVNyKBDlgOI/I+ZoyF+5XqUW5
	 6GV6kiqpTOR4HQAw3iR6HON/dgxQxASlag5GF0KiQqKUe/fnVQQ/VN+FzPNtXW6QFmqTE
	 ukI+DW2Uankhe2IRKi8zhrXUbYOl/eOz+iaOuLQAeaJntxvFb6flEYbR4o0TWUmWHEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796990204;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zBxKXEBb/yyUulSAg+tpgaHkGItgVepSX0Nts1TFo1o=;
	b=rbwvMLiwVG1s+UJ/dnPvsJ5hyGX+PXkOY+PDev2iL/m2sGdINLwD2TsyW3+dmMPra1ht
	 hR9Y1Tg4AJoGMJoWhZkv3ntYA7wdirgx1uOhFbvEbKyja8Ik/EJ5D7KYtc6QefgN7qlP2
	 TZIIqe2Beqbpb4G57GhhcROAuXcGypSyLETQUOhgYYHUc/T2jUm9UennhLx1U9Y5eEnPu
	 uA2sKjMXEJDWlsOI2ILzL0d720lopuNjhZZOg0I7ORTOUo8I7bfvWD+VIikUczYCPRXtj
	 PXkJNCTd/PcZHtHmSXY8+VZjcaMF6NFKV+uZXvOKjFh679FZDwWzE63YizWEKIgotmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="YXAr/64l";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YYfvwcVW;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D447606A31A
	for <linux-remoteproc@vger.kernel.org>; Fri, 11 Dec 2026 11:56:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D447606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YXAr/64l;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YYfvwcVW
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8p7Aq130772
	for <linux-remoteproc@vger.kernel.org>; Fri, 11 Dec 2026 11:56:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zBxKXEBb/yyUulSAg+tpgaHkGItgVepSX0Nts1TFo1o=; b=YXAr/64l9Cs4TV04
	QHMvOu43S8Qiyoc1wmAwDAtkqmNwTC97SiHNKQUB/WuEbWfa0i30ErMrfI5GubYA
	XyQInqyT6yaVBwkeoK5ZwF8DpkFEzzdU53osP+6zsQMToCUW3H0Q64Jm3M0oQmxd
	2XHax3GZCkn/PbvCy8hZPm7C54pTZyIHv/V8PINoF8DujrvWssYTHgF/Gh9HEEqh
	VfOvC68zK0mDQnETtw5wV6tjyTuMl3lcqXVGnown6F87oSTX2GSTt4KHh9GWpcPK
	obczSqsC23cNdvNyukq9HhPupVzbs9mugUyBhtSic47s3Bo45j99+w4zbsdGiSvB
	+pQNLw==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt8h578-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Fri, 11 Dec 2026 11:56:43 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55dc507006bso2366421cf.1
        for <linux-remoteproc@vger.kernel.org>; Fri, 11 Dec 2026 03:56:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796990202; x=1797595002; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zBxKXEBb/yyUulSAg+tpgaHkGItgVepSX0Nts1TFo1o=;
        b=YYfvwcVWYV0IfA0ZK0akMLy2dZK4iJJaYoSUfva89BFRRWjqMz+ge1wWcUZLI7rnyk
         cYNUsPcTq5g5UtYo/b0QX5y9LNkQZ1LlHxkKtRWH4YDV5t8so47nBXuTMmqJbrGlOxJR
         tTBK8M7inQQwuEfgq9gVfm7PFpWxZYTnNsMV6sbHDTe/DdjS8fnunqvVHrx8ORxRXhmU
         dU4yqaGCsstOPD7jSbSG6XwO/zMhhCN8yMm8jC1eF7zwPIuWamkC9gufIcLGiyyh2ZfG
         ZbrMwqZeciv5CU7ciR3zAcNoInsMSCpez/OZO5YxlMix5DanPFSCB8zW8LAlTYraFsRy
         7h2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796990202; x=1797595002;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zBxKXEBb/yyUulSAg+tpgaHkGItgVepSX0Nts1TFo1o=;
        b=pDRRe8Q88GF/LocKtLohw8iY86VdZbgP8PyYj+fWREIznVqEiXwNyxdOJb8O3YbH9g
         JUy4QE/JziG0hHyVsKDKu+i4m4oFVKIGzW3FJybHg4ElgKDtmuuKQ9ITImYPRxV12z6X
         cm5vUgP/FakAPQTIMBX5rcxomhp5onnHyg35ptr9b8eW720j/j2JxVpA41GJJX06U0SB
         g0RNg4lZO/Zu3/oSpsESTBuu6gkmT9dg9Px/fTt7cfv7Glp+lEhr5rIiVLemYVSvsGLL
         /u1/BuxVlrVjFNSUnoxL5k3anAJ1ie5WK7mrZIHnmvQW92pm7kXBGn4s4CIAm7mQcmRq
         9aYg==
X-Forwarded-Encrypted: i=1; AL+hErGNfdLMzz6ELkOKyTAJRvsZxz2Mz/HzRyoaTaqMtOvPcuFpNjp378Ul/BBtQq3r1QujbUXPSqurZ9LKsst5UzfK@vger.kernel.org
X-Gm-Message-State: APuU4Z8fSEbM+CEP1p7Yc5+EYxajpThG5rF2F7OsQmcZcgCb0KaIO9pR
	w+EljH53s3XYqNvp/qbkybneU7MqVJ5FOwu5lg1S+sBoSTL6ywszcqTGGr8pPs2nTRp74omx9Dw
	jQPZQS9t7OFU3aI+W+enoY4uIxj3NHgRmIdT6xNN3JEXaw3dCHUJ08+S+kopUbuLDLsVbTNT4
X-Gm-Gg: AZFdTZcvqyl4maFUc6TQS0V45Iuzcfh0bAUtM5vFzwmI9kriCyQdJ/eozV10qGpjt2c
	tBSV4M5s8CD221QLIv6HewK9fMXW+kgY6bCwg6w4nnrIb0GJc9Z+MkAlPwLRNd9nfp+4iKdArq7
	s59CkIul2hqIFrE0jtwl+okr3pCg7op06g5tmxXIUXIY+/RI2W37N8Wfz3bK+6ehmXW8wyDzSdh
	f1ZonP+Q/Edho75qe890fcDhhs5yvlHzj/6a6VEgqmRUFGlbFerkQRin7MRpruNXeYgfPxIc3Ma
	nByciB7QkQTRCxY2pm8b4CdRs4EagXIAPx5OF9hPxTJtY7mrIT/jo1qdjRAQ4+mzzTO/CJIqWgp
	REk9ro+6EuYIQQjsTBOqemelwUS2U6xWYNNldOt4PGDACAhfqFShWsF2r372cTuSDnG5qjAM=
X-Received: by 2002:a05:622a:94a:10b0:55d:37a8:9d96 with SMTP id d75a77b69052e-55e99007cc4mr39823131cf.2.1796990202255;
        Fri, 11 Dec 2026 03:56:42 -0800 (PST)
X-Received: by 2002:a05:622a:94a:10b0:55d:37a8:9d96 with SMTP id d75a77b69052e-55e99007cc4mr39822751cf.2.1796990201639;
        Fri, 11 Dec 2026 03:56:41 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0bca72csm72159366b.80.2026.12.11.03.56.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 03:56:40 -0800 (PST)
Message-ID: <40e56624-fa39-42e2-b4af-88180d1a1872@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 12:56:38 +0100
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/3] arm64: dts: qcom: msm8937: Add ADSP remoteproc and
 APR nodes
To: devopenm@proton.me, Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261211-msm8937-adsp-v1-0-769130a489df@proton.me>
 <20261211-msm8937-adsp-v1-3-769130a489df@proton.me>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261211-msm8937-adsp-v1-3-769130a489df@proton.me>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0NyBTYWx0ZWRfX0F2mJTaJFH06
 UZInobpn4iiSmEbsftX/MxCk7Y+iYEzCNBdPAQTTg3Y0ZtQ11mIrjvDhylm1HjnCsEF4HX9XL5C
 BbZ+RtSVl2XbDPSR1S9K/vaZ9e5AImyeVO6hnap8zqu3Xlg0BT3Eg1n65zmeNR3YXC+dYqqVN1x
 bvMgIwfrvtXKpHEFkQrxhcRv1kcvtLue/AazWE+jJzQtZqUG6As67lyRltzofbhHA/KR1QgggNh
 CRTvcLDA8fJXzqvdCSqttwLAw6wCOvCgplfPhN7/RahghQAMIKjrlDc3XLC8052ofQZTba1QnRb
 lV9o73+J/Du/fp4PtrXuhxa3e6oyWEz2u6F2IE2VIOb5PsicbzDXcuWL9ximpryD7kAPXiERMCe
 +oEG5dlp/dXS6q+ZL1ti0Twauz6gyGGWly03Ks+7whxjqhGkWUmm3cj1l/tv3rGtYr2AbCIB6+A
 s6wct50SU7RVXoH9+6Q==
X-Proofpoint-ORIG-GUID: vZ9sn-EaUL_EmCxL-p9I-LK5upXwXPSA
X-Proofpoint-GUID: vZ9sn-EaUL_EmCxL-p9I-LK5upXwXPSA
X-Authority-Analysis: v=2.4 cv=LfOpeTfi c=1 sm=1 tr=0 ts=6b1be4fb cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=iHvFKtNKsoAyxcb1hrUA:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0NyBTYWx0ZWRfX6x2tgNz+pNx3
 2tldatz9lw5sdjCRaBy3d4yL5zyNb7afCJ1YDtie7mPoy1urIXo0dNqWjoGJJ0TCsZ1HjIGveZy
 ubiI9C5WoZDxLW7TD7n5r4O5SEpv0uo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 malwarescore=0 bulkscore=0 spamscore=0 impostorscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110047

On 12/11/26 7:22 AM, Devon Openheim via B4 Relay wrote:
> From: Devon Openheim <devopenm@proton.me>
> 
> Add the LPASS/ADSP PAS remoteproc (remoteproc@c200000) with its
> SMD edge and APR services (q6core, q6afe/q6afecc, q6asm and
> q6adm) modelled on MSM8953. The q6afe dais node intentionally
> has no MI2S dai@* children at the SoC level; boards add those
> along with their sound-card wiring.
> 
> Keep the node status = "disabled" at the SoC level for boards
> to enable alongside adsp_mem and board-specific MI2S/sound-card
> wiring.

Please ask the LLM to scout the last 10'000 messages on
linux-arm-msm and adjust the amount of verbosity

> 
> Signed-off-by: Devon Openheim <devopenm@proton.me>
> ---
>  arch/arm64/boot/dts/qcom/msm8937.dtsi | 110 ++++++++++++++++++++++++++++++++++
>  1 file changed, 110 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/msm8937.dtsi b/arch/arm64/boot/dts/qcom/msm8937.dtsi
> index 7de6447de..3ad4cef11 100644
> --- a/arch/arm64/boot/dts/qcom/msm8937.dtsi
> +++ b/arch/arm64/boot/dts/qcom/msm8937.dtsi
> @@ -8,6 +8,8 @@
>  #include <dt-bindings/clock/qcom,rpmcc.h>
>  #include <dt-bindings/interrupt-controller/arm-gic.h>
>  #include <dt-bindings/power/qcom-rpmpd.h>
> +#include <dt-bindings/soc/qcom,apr.h>
> +#include <dt-bindings/sound/qcom,q6asm.h>
>  #include <dt-bindings/thermal/thermal.h>
>  
>  / {
> @@ -1840,6 +1842,114 @@ frame@b128000 {
>  				status = "disabled";
>  			};
>  		};
> +
> +		lpass: remoteproc@c200000 {
> +			compatible = "qcom,msm8937-adsp-pil";
> +			reg = <0x0c200000 0x100>;

sz=0x4040

> +
> +			interrupts-extended = <&intc GIC_SPI 293 IRQ_TYPE_EDGE_RISING>,
> +					      <&adsp_smp2p_in 0 IRQ_TYPE_EDGE_RISING>,
> +					      <&adsp_smp2p_in 1 IRQ_TYPE_EDGE_RISING>,
> +					      <&adsp_smp2p_in 2 IRQ_TYPE_EDGE_RISING>,
> +					      <&adsp_smp2p_in 3 IRQ_TYPE_EDGE_RISING>;
> +			interrupt-names = "wdog", "fatal", "ready",
> +					  "handover", "stop-ack";

one a line, please

Konrad
