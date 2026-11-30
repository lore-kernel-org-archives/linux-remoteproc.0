Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796040446;
	b=nzuzrsnGgAYRgdtihfMo7EE6dKjQNHt7wSTlNN3yIDeWugoWGwL2qLL/9anYMFiXGjOf
	 meoJ1o0QhdftpvWaNykWZwXBXxDexKDMmoZAjXrXugTVEmA41lE4MjkXr3ZZjyPGLtesD
	 PmTxvmGo0q42wXCnUlv+IXYGB1Lzft9RGEZ9IGeRiTiyDgyZt2PUV3qf3TLu3xtnlRhb1
	 pjKXMma3FCcl13XHlVadwBuOjuoPGuxs503n9DJ7GSr9w8zc8kXVi9Z9BNNapOxP/ld/q
	 EoM6zjw3Lcm4+0k7Oi8lY3K0wsExq1Ssxk8BmcjfmHePr+W96wPf8COD2W02Exs9Cyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796040446;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=81Zd06e49qrhM49x/hudJtR+wo+Ziv4HuXdyVZm+Zus=;
	b=4bAy9HHPz7CURlQPr6adQ7oiei9mNXuLpKgYZXdxMKkdcX3zZfrzWHmPB7KE3+0yQ6/C
	 QSXzxyyMzxYZ/YfmwuU6X0cmKvepj+VC3qMuAtLLXGfWdZw94VBLvyZMQl9mTDB2jO03r
	 WVGA5dI2p5S8Kv5J7jp7neyYbVhnjl63V//h9uhRRnaA4t1jgK3rdITW0gQugayhCAukz
	 AnMh/uy5k3c8XW9uqT4SW2IqCi/UVF5PCkIbal04iyNcxvfwnvK1SXY42X/N+Wk5eD8Pm
	 wAoYToLFULxNN7iN2Aczv/5z1EpLQwM4HNm7HXsURc+lWa+oLmxPFIY4vj7dS93PcPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FpCxis2+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SffiSdVa;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F367606A320
	for <linux-remoteproc@vger.kernel.org>; Mon, 30 Nov 2026 12:07:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F367606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FpCxis2+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SffiSdVa
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUAI4CL1970462
	for <linux-remoteproc@vger.kernel.org>; Mon, 30 Nov 2026 12:07:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	81Zd06e49qrhM49x/hudJtR+wo+Ziv4HuXdyVZm+Zus=; b=FpCxis2+OlT2Fn0g
	G5XuQgfhNtqlM9ZbzV12z/6FlcBiOwhTwDXtoAgNu/lcBPFuBj03e2eh2NLm8Mwn
	VmSm5m54VbCSS9Hh6iOcGfPwSxNbdX7HYNsu17+UuyssXqNt6pwUVGkeWCCzxcBR
	2voaqrpTTweX6y55NHb6vsoG1CvwFe+bEHAV4PBjQq7L9TYUDG5kOuIEi7VUk+zQ
	RDywvhqhk1GPN6ziQzgcfBycPnSSJQJaLHzzsh90VnzOkYDXzh+zd60R/EpyYTda
	8sY1zNkh9kWJc9EUBV2oYlBnbgJ3A2AIVwIx4LcBVQJKS7R4XF4jQ0XgKN3MocdF
	ubm/Ow==
Received: from mail-oa1-f69.google.com (mail-oa1-f69.google.com [209.85.160.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9793gdvq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Mon, 30 Nov 2026 12:07:24 +0000 (GMT)
Received: by mail-oa1-f69.google.com with SMTP id 586e51a60fabf-4ad62d600beso1675743fac.2
        for <linux-remoteproc@vger.kernel.org>; Mon, 30 Nov 2026 04:07:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796040444; x=1796645244; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=81Zd06e49qrhM49x/hudJtR+wo+Ziv4HuXdyVZm+Zus=;
        b=SffiSdVaYvoJ6ZPWE77ILNGJ6xwQePVYXIcRCmjL6M1mmpFZzSU4g6iMp2ykCDa7dv
         Rgk8m1bpnzBf+4TruNxL6NLtC66KTKBQlcFZLQjIAA4nin9sh4W8gs5a4guk+cm3+B5V
         VWD8sw9S4KoGVFDrSMWlWbTrrAAgKip/0Vw9minmKfPaZUhI4JG73/CdW/oRHT9LYV4Z
         I5cztsDWfA2gJYzVFxaUJ979magGhDesO6dNo/bviZo8Y7JYV8Pr0IzUFFvTCvBVvf3V
         hc6/vvZheq3mgWvCiacrgMymzlSciK1B31jjIxny907s/z3WFqL1JArQi+OKZYMpHts4
         tesg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796040444; x=1796645244;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=81Zd06e49qrhM49x/hudJtR+wo+Ziv4HuXdyVZm+Zus=;
        b=CZGcWaYRmXX4hIOVs/ZlEMqiSWTRNwWlrYPjuPQmaWeIehwOOxgYWCZBnUjoWCQnLT
         tTXdZH8Ma3hzVLk/RgnVa87deHw3pN+qD65wDg/poqnp9h0kUHbDtgUoKwiGRfOIDg/t
         2qqZQsjAHxVdA2+kJwpHMnwhU8FbCR9hN9BSctTDQdxr547DQUq8oAILy95DZfz/DAz8
         7/AkoK5/5CebMVFbJROOgT/q+6A8PsYOuY0ruXDVYEn2mOUNdzcbHEs2foSf1JUJt106
         54NlqvvId3UbNz8LSHtn72wzF2cbJtKAtwv4L0OvJftgI1AfF+qZ1UgtzVWG/BSwEGr1
         2mNg==
X-Forwarded-Encrypted: i=1; AL+hErGp3aYzW0A03PWUQjUkusbdhY0yWuJas3eAUVjJhL45C4t6fc98p3qdHyEOHIQMbqSSmuIpA1E591zP228PuCsW@vger.kernel.org
X-Gm-Message-State: APuU4Z+wMb/1UBxXJkKGMeMKEVsTjGuPF3BJtfkeWq0jVg+Z1EtsIj13
	ywIKO9yxt6U42S9jIQlYAHq1IPfE4w9/YmTZbzI/KlUPLCcGf3QdakmiSGhjLxZcsuIYZ8zcOm+
	YiWAoO0Vy3798MKV7cEjewTmrIcBWoOvaG/m6dxcgE/Sxzvs4EqU2gxTXi/m6aXIo76OM3rPt
X-Gm-Gg: AZFdTZePXQYJnIkQX2XMG0qDjB/Cx8mh9ASEujnfKgLRMt168AkedpwMLxEdk0bueBg
	0HONCrWjeYiWiL1UyQfbsL4XNf7OhMRN2jvD9hKHw2yiJ30IXwX8Ug6Z+P9BNHdpjNahxK2vYSx
	27dsco/YCx3WH4wHLOOvBiL1JZ63Tgbfonn/x3MSt4Nbbn4boKDWmPjfIi8F+HYqXsX0LGmW95A
	l5oog3qDvRCMdijZCXpmw0YHno0oBnIIAyqlTn5Xyz9AywJKYt90zTL9j29P50sQZvdOsHI6NF0
	mtEoQTQWo4jxkqDlKzw6UFt3AeNPvRIDrH3F9zVL765if5hU0Wm3KTfjkIr4oEvFLGoaoZV/3VW
	jBWZES/DQc8Kb1w0axVz0SYxpAI4xM9EhsaWwPvkhPxynqLnizKvxNH7EVaTbgTentLPZ5xA=
X-Received: by 2002:a05:6830:60dc:10b0:862:b556:3713 with SMTP id 46e09a7af769-863152dbf82mr35927763a34.1.1796040444109;
        Mon, 30 Nov 2026 04:07:24 -0800 (PST)
X-Received: by 2002:a05:6830:60dc:10b0:862:b556:3713 with SMTP id 46e09a7af769-863152dbf82mr35927700a34.1.1796040443643;
        Mon, 30 Nov 2026 04:07:23 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513b022b2bsm1161350766b.83.2026.11.30.04.07.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 04:07:22 -0800 (PST)
Message-ID: <73672f35-f705-4ee7-a45f-3387a6879d17@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 13:07:20 +0100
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
Subject: Re: [PATCH] remoteproc: qcom: sysmon: Skip shutdown-ack state check
 if there is no IRQ
To: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        Gokul Krishna Krishnakumar <gokul.krishnakumar@oss.qualcomm.com>,
        Jingyi Wang <jingyi.wang@oss.qualcomm.com>,
        linux-remoteproc@vger.kernel.org, linux-arm-msm@vger.kernel.org
References: <20261126060728.784236-1-gopikrishna.garmidi@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261126060728.784236-1-gopikrishna.garmidi@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0OCBTYWx0ZWRfX8U+VFRXl0oPE
 r7szzexHZgJj2P6o4x0PqyFeVs3d/Qu6b8UIb0iyqcVHB1mXd6go8RDAYBmseSwl+ru+6x8WUUW
 MGm2eAFSpRBT6oSJ9rNR3/vZWOVBtHY=
X-Proofpoint-ORIG-GUID: wRGr6q6WnYqaBPXr-XfKTm9g7wNGhHjG
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0OCBTYWx0ZWRfX33YXj6f9CB7w
 80lu2aTNWYU56ZzuR4DdL72qQfyCa/XWCDtm84IiqUQt/385FjMXlJvo5hhBtpdd1hcOfNaQhmM
 40pTqgAZVcO72hXR5aeigNVVBnZVLjm41a3CRPLz/ZGJhXO57PsODru5wIdz3niICbulStvNwDN
 O2BWMAP5aFFC0LVkOpPW/EPFKyGszFa2tLReFruQZV4yqJiEVdo+buljx+3KTe/iQ15Hbd+KjYy
 nAqVpP6jm3wQlU0ABtojisQrXM9lJ4kPPQTNrsnFghDjz57TFdnq1rYe3pw8VlR99rndNYX21dp
 mUFXtTa8v4BjtXoXVnNG2mp2K1X1BOCCMwUpeFte/WoyJzDLslyroqszVpLMs/Ph0haWgGH5tdY
 O62qgspYcKpfyQU9z3dHtn+f548tLELy+3ZU2dzk/m1CgEi2mCiyJ6Zh40lFyRPMATxcCH5RAd+
 6TXvSB7ftkVnkIq/MSg==
X-Proofpoint-GUID: wRGr6q6WnYqaBPXr-XfKTm9g7wNGhHjG
X-Authority-Analysis: v=2.4 cv=GP2dgeNK c=1 sm=1 tr=0 ts=6b0d66fc cx=c_pps
 a=zPxD6eHSjdtQ/OcAcrOFGw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=SiA4zVNHqshW_H7siuwA:9 a=QEXdDO2ut3YA:10
 a=y8BKWJGFn5sdPF1Y92-H:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 bulkscore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300048

On 11/26/26 7:07 AM, Gopikrishna Garmidi wrote:
> Not every subsystem has a shutdown-ack interrupt. The SoCCP on Glymur,
> for example, only has wdog, fatal, ready, handover, stop-ack and pong.
> In that case sysmon->shutdown_irq keeps the negative -ENODATA returned
> by of_irq_get_byname().
> 
> When the subsystem is attached late, qcom_sysmon_shutdown_irq_state() is
> called with that value, irq_get_irqchip_state() fails with -EINVAL, and
> the driver prints a warning at every boot:
> 
>   qcom_q6v5_pas d00000.remoteproc: failed to get shutdown_state: -22
> 
> Return false early when there is no shutdown-ack interrupt, since there
> is no state to read.
> 
> Fixes: 16472c99f469 ("remoteproc: qcom: pas: Add late attach support for subsystems")
> Signed-off-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
