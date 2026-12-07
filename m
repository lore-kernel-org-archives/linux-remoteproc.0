Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648074;
	b=uih0AM/7c53NclQwq2LzuSb6rrgmrNZvEXSSlaC3JSsh8sbq3SXC5BiPr/oQIhJubLiQ
	 DlXg+5q3ST1K4LtZFVWQsGH7Dk2hi/N9wnAHhmbAnQdMc8d5KaXwZjGARl2IsxQK9/gXV
	 hAzikCm9zf6fyDIKExDoAPYejp0DlBfBhC3OnkLxulq/xpqZQo8kYYNvpYhiXFjLHV8Z1
	 bdTPF87LY0+fTjcix0knnfVxFBZcDAEEWOHPMWIWgfyjn5Sg3cPb1mORDOtzXU5ubZWv2
	 M34l0imVJoGf/OitFVrHj8bSkOrtrqfTV3FbTX46dI97AGKiYHQSa8BwkYzQrg82vFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648074;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fE9DkRhjfNhnsy/RUBWt/N9BE/PlRjdvIwjotZUcw50=;
	b=PY8hNBUhMqJhI+fVDxjeeBywWTWcHr/ZHBWZtFHAPQZCORp/aQ4WG8OgOhneqHr5Io7Q
	 n10yJqteiZyJ4B+5OvGOcFJFmRMWd0v2mPbOSIPxcZRt1QtctCUOadcT195QCPg5BkI5x
	 YUJLhKer01lF/9ik5gjLx65/wJQsUgzEH7gkG1WKvcW7hs1K7TSNAhZgqmh5z3N5Bkf7t
	 2J8GQ407KayBZIXRKU/2CwiN8SsLvYYWssH6IOSaWly0SPPn4lqoPr48QVix38uYbiQhi
	 TsR2AehbX+JRwdlW74q1o3AxhhqVFVjJtqjrzlcueqYXvD1U3ph+RkzfZ1vmOLDHNFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VbgCl41f;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jJRFIlth;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F05A606A31D
	for <linux-remoteproc@vger.kernel.org>; Mon,  7 Dec 2026 12:54:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F05A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VbgCl41f;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jJRFIlth
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AQ0u22875734
	for <linux-remoteproc@vger.kernel.org>; Mon, 7 Dec 2026 12:54:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fE9DkRhjfNhnsy/RUBWt/N9BE/PlRjdvIwjotZUcw50=; b=VbgCl41f2tEBUoqz
	AXLKFaRVOOcw0iP6qeJ5SZRJz025fFcLslLMmepkNTxPlcYYc6/NXKMNe5WCjdlM
	K04wvnr5+TXa+YJFE1KGHcNJigcp6/6xFzguFFWIu4vZrhfmT5zpi/bqlrLXVZWt
	k0XZcnbzqLcbggi9xYO1XOZCJLpG2zW2U4IfeeJWP6aEs8k0mo8Pe9K/SCM3hPDw
	CfU1csk+5nylxei1HyY3OsTH8myYJTymIo6gBKiltJbz/zt54khqXu8LIQmt+3hG
	UnLQKFl0EZkhU3MDcaW8U0ze0G33F1tmf4DEOUXFBxLADUlUsiIHwXzeAW2BU0bm
	Z9PGNA==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtau8s3h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Mon, 07 Dec 2026 12:54:32 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-530cd3dff25so5333571cf.0
        for <linux-remoteproc@vger.kernel.org>; Mon, 07 Dec 2026 04:54:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796648072; x=1797252872; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fE9DkRhjfNhnsy/RUBWt/N9BE/PlRjdvIwjotZUcw50=;
        b=jJRFIlth1kMXkA36zo3f4dZtA2Azh7hvyWiWUY+kQfLBqekL+yqkBjcy/hK+5n4Z/P
         xszDzIIYWHepAQEU5iAmjdt9bTLaqlOCY3F3rj4ztcUpbuSApCzdDH5yOAhf2eEDnDVH
         UDtLT/4+A/KgGY8CANYKnSGnXsqwRnx4PCzyTUafZr2XFB/grjuqCzIBc3pVLudsVwNe
         NtMup0Fb48IGkZx+LeNlMe7EpcILYp+6M0H+x5nff0Q+sucu+PVDMGO06i3k24CT3ZaU
         OQYKMZAkEazNOLCPsvIu7zxm3VHL5WYaNN8YPuJRepG9OjGT4v6ApCEBVm0AmbV3lKGs
         YIUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796648072; x=1797252872;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fE9DkRhjfNhnsy/RUBWt/N9BE/PlRjdvIwjotZUcw50=;
        b=sBU5WER5G2Mm2rVq5+saLCLpEvt/YbHdEOlgNSloy3SbV7NneAt4qVmJ39AHTxyIsn
         Jk11eVMoMbJHfy9kBNtF/8zz9kJAlh3Mi9+k66Bn4UJgTmJ+Bduoybc73ZgJtmoO2VmA
         2CNnOJ+EYJT7wCWWCfapIrkXqUsz/q7ZSMcpOirvjOiJFToTBd0ypHz5j+tn4uMkO3uK
         +ysx75Fm/xuWOR0eUe2SdmeFxnzAuC5VWtoQnvZfhUUfcOK70XBEE74pvCXmVdIQ7pMv
         rZEjcPdG48tBQddERX/SQp+iGOAxwJ5sb/vMFHGYuMmV8lBpbaWNWV649XMudNj4W8EN
         oerQ==
X-Forwarded-Encrypted: i=1; AL+hErHYENlGa52v4sMKzAbSylTVPwbG+1TL7jCWM51sbRUbIZxBOkbENt9uo55th2TjFaas4m8jmN082pPIiro+z6tg@vger.kernel.org
X-Gm-Message-State: APuU4Z8lFwwsGLs/mH/7XXNuc2TDHctVE6YAdAD/dZB+w0iM6/vU6Pk6
	SDjfmXvEPqMCg+jnkpd39m0kSKqkIjIMVdqsMwEFjCE8DpZ+WMOjJjnrVGAFVRG2P83XG7ce13N
	aZi4ztkv2rlt7nfCzoR2eLR3yytbiYzCqEd/1dxEwQeekf9WZiw4dP67khAh049p0RTAn2GIE
X-Gm-Gg: AZFdTZc6vsGhYviCUy1MXTWgDyXKq3vL//hyREYMkAE1xh/CDXnLMMoXo3YJLj3z+BR
	7MEqxlSx44bDUa9B26PrO5oBqK7oQ5yKqT1w6EAPHUPOkfeFiRDNozuZA7vpiNi8J7TbYfgKz40
	Sa3+/UBCtPmPYvPFNqPk0/HG4YZ5T7wZUTJybQXAkZmd3k6ugSJL0i3ActAc6Fh84spkIGQCIwt
	Kxqo6yZHjQ8nUFpjlROC00j4wBCXvMUC5h5K8Y2lR2eJyh3kd9L+7lnFVzw05IdM5eSD8ij5Vjc
	pZmWtUH0drxjd+FhxTZcp+l2PMP9R55OS7N3M7XnMlDh0SintOhgSN3FCDguajsKvB36QbgY0q2
	qoR3oKLtgZaROW9/hHOcgW9at+r68PKiPlelYvRzRt1w12+8Hrm5ycC2AdGt4LXKhoZhNoA==
X-Received: by 2002:a05:622a:4483:b0:54c:f895:e4b4 with SMTP id d75a77b69052e-55e45fe39b2mr106430871cf.1.1796648071550;
        Mon, 07 Dec 2026 04:54:31 -0800 (PST)
X-Received: by 2002:a05:622a:4483:b0:54c:f895:e4b4 with SMTP id d75a77b69052e-55e45fe39b2mr106430641cf.1.1796648071030;
        Mon, 07 Dec 2026 04:54:31 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b9289sm416145766b.10.2026.12.07.04.54.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 04:54:30 -0800 (PST)
Message-ID: <047d0e9b-19a2-40e0-8761-ccfc016fbd74@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 13:54:28 +0100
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
Subject: Re: [PATCH] remoteproc: qcom_sysmon: Free shutdown-ack IRQ before
 freeing sysmon
To: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>,
        andersson@kernel.org, mathieu.poirier@linaro.org, abelvesa@kernel.org
Cc: sibi.sankar@oss.qualcomm.com, konradybcio@kernel.org,
        rajendra.nayak@oss.qualcomm.com, linux-remoteproc@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
References: <20261127084449.2029868-1-gopikrishna.garmidi@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261127084449.2029868-1-gopikrishna.garmidi@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0MSBTYWx0ZWRfXx5WL9et7H1Ez
 RXp3GRXnxzHA4Xn7JKrMUvtp6dPhETF02xQcxmsaltOuRy1AX42Mogp91XS+adoVa4bYwYy2EYu
 DUqODax5v0WxtHLtJNY0WOzm9mdLyAw=
X-Proofpoint-ORIG-GUID: dPqC5w6we95rUIVADhVeoakxpcQ_5w5Z
X-Proofpoint-GUID: dPqC5w6we95rUIVADhVeoakxpcQ_5w5Z
X-Authority-Analysis: v=2.4 cv=HtbjiETS c=1 sm=1 tr=0 ts=6b16ac88 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=Xp7mfofeAdtwPRAwpkwA:9 a=QEXdDO2ut3YA:10 a=ZXulRonScM0A:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0MSBTYWx0ZWRfXzOSf5OBmImSG
 0sODn0R1nJSlxlKnfk96BsAeYQm1/Tu8w/0IMOmWucMOpVz76//H3BoewrL7dGjH271XYO7IGQL
 wQfIh7OtIKl5Qbh8ZWNpYzK0thtQRW0kgCa+5y8xLM6JzIGiFr/e3R1c3VpVxM5Scy99LtpQxtB
 VvTJ2R/B1zh6RTbjYQH8qg1rmF33EooskkrsA0kmVyr/66h/Jdh40FkV1KFO9cQpntGDwMU0EOt
 3D4K+0a/nDAcJCVzZ84WkOlgcWmgHbyEM4hFt7IVUSQ6fAAXkXk86Du8Yjgdj2i1WEUuxSuVGj9
 6oP7mYXJ0rxcWjgmzydH/ikpVIfQGyXazMegxfMJtKsRSE3KXiPQrrqDdKAJm+4GVDAeVt/nAoy
 FeTbCWsAETURAuJfZNW+7gbCevgts8v/geAxigGWf2R7Vfti70ToZREbdcsER2gVtZrnXNrRDjn
 Ht9kvv5jtwS7Vt71Kuw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 clxscore=1015 impostorscore=0 suspectscore=0 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 phishscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070041

On 11/27/26 9:44 AM, Gopikrishna Garmidi wrote:
> qcom_add_sysmon_subdev() requests the shutdown-ack interrupt with
> devm_request_threaded_irq() and passes the sysmon context as the handler
> data, but the context itself is released with a plain kfree() from
> qcom_remove_sysmon_subdev() and from the qmi_handle_init() error path.
> 
> A devm managed interrupt stays requested until the driver core releases
> the device resources, which happens after remove(). If the remote
> processor raises the shutdown-ack interrupt in that window,
> sysmon_shutdown_interrupt() runs on freed memory.
> 
> Free the interrupt explicitly before freeing the context in both places.
> 
> Fixes: 027045a6e2b7 ("remoteproc: qcom: Add shutdown-ack irq")
> Signed-off-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
> ---

Acked-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
