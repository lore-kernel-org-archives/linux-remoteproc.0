Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796805593;
	b=oSWyJO8p3PF+9i5dSLUMiZj7m1b/R/0VKGCou0frEEb0itp7yKdmqbm3fOX3zWLFErZo
	 /Yi/MnzDV8VtvgqGUzrTrpunZ3f+9Zh4SPWCcsSdK6L5KNk4xQqc6ocXU1X4mF2ZXxb/y
	 HYamCX5bGEzYXSjT5xCGIdNr8LaI/QwlH+LJHS4tq/2uHnHY+guObXkFYOJqjMWvAytbJ
	 QwlHTLGn+B0434JjENJyF3cX9BbBypHoXK0guUK+agE+FCUFQyT7XjV1iWJNxF1ZUBito
	 ludBXVn1wx6yo0CLxw6ZQueI7el7N5dO+tX5OpCkhGvH+xhUSLLYD/dmeHYpMeGn4/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796805593;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=GS3+Ks4RjjZyII0N3XCV/NvkhQFFvPSqGYUvASZDsSE=;
	b=yFrUZkc7ZlpxJjsPWm8Wnd2F1BuIuoTRoJqdfaq2Rbh3ZdGaEiDdvac2T6A5DaryPWbr
	 if+G7ZFHONLncdGY33DjprJupebABcz2sOochiywqk+Ruh1hpOYAKuCaz6jehaUljH/Ba
	 TZRDOYnxkuzx1Ue8h0VBMRiMBIQD6EH+kA/ayldLYURaOc9SYWgZaMxxkEs0aoIRDIERx
	 P7YCPQDpiHGenER02wIQWlZ1fa8pwpeaz0lay67XkTOVimNjjNJBhf0Yxlz93icAj98DY
	 CwnNYzDOGif43LsNtQJr2YaJ0KcTi4TsT8ubiFwgAQ+iRFzTmemTLQCwJNElvz5rH2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=agvqoT9S;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dwENE7tF;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E250F606A31D
	for <linux-remoteproc@vger.kernel.org>; Wed,  9 Dec 2026 08:39:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E250F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=agvqoT9S;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dwENE7tF
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97aJcO568885
	for <linux-remoteproc@vger.kernel.org>; Wed, 9 Dec 2026 08:39:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GS3+Ks4RjjZyII0N3XCV/NvkhQFFvPSqGYUvASZDsSE=; b=agvqoT9SK7b5Rmiv
	S/POsBLvOSxOYYJNnixEZMtJJTMijLnwz1zOQ9z6bU3FJ58ciY2PI5mFkGyqR6h2
	O7KnT01gdfbXy4lAsMvopuT5BaUFwhFDRnmsCJzRSky001Zna/q4nmQU4rjm+zyl
	j3fLH4Ud2EbeADz1fUx+d0m1DGjdlq/LxouvshiFFRun8QwhjAyQAMm7PD+Jsa6J
	l9m+FguIBe2hPwWnE6Dbt+BKx78h0n1+UtLHNFJwjBKU52y7bU7zw+o1WYdY6kB2
	NMpkV1MMcDl4J22U1lsh/asNi3V65VTmM2HdOyW3XJDh/AwwAEMHsnpdQ7FOZtjy
	jUbwJA==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerfh2fpg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Wed, 09 Dec 2026 08:39:51 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-9212747f4a4so1452626d6.2
        for <linux-remoteproc@vger.kernel.org>; Wed, 09 Dec 2026 00:39:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796805591; x=1797410391; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GS3+Ks4RjjZyII0N3XCV/NvkhQFFvPSqGYUvASZDsSE=;
        b=dwENE7tFM6p/et8BzwHfo/M/2RbMOIiPOPNY+9uMIbu6D5dcwT+TbTglDxl8ijtYEi
         X3FSXaB4bwp+yWYKVVOGs5NPUs9IqEs7coK5hCq2h4dbKAWSz3j2kpmEgAHRjD8LyRpm
         nxOF73Ap9PT2m0kpEGozxUhY0boT4+JRnr0h9MbKLvBD3sXhVTDR3Ln9zNVjk2NnVvpX
         qVqbljucAsBCLHdrLhDbyOetBCYY5NH/SI6aCZFLzRjlp2LSYDs11AYFndgAsdOWbiI0
         3e+nAZUsmDNDY/YllCDsgTCRluwG3jjihnxg7v+b+OyAr2950WCBT9mKRazB2hUBi8+X
         KS2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796805591; x=1797410391;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GS3+Ks4RjjZyII0N3XCV/NvkhQFFvPSqGYUvASZDsSE=;
        b=0s/0E8fC3xeyTeSY+cI9cC9lkJVc3Udfb5eOC8ZhvYQOaUMwaAB5x8RmHhySu2Vssd
         K84xR7COzIvNd3wbdj/WmHU0S3V6WTgRvaqA4Khzvfisx04WmC1Unu/kb57Umz05t4iU
         7xKYOOm5YELfJJZNA7dMZ3c5hueoo5EBdOdZgTL97MKbG71GZ4pYB7mAG0K6BqhguJIn
         H9jkRIGlBQUYl+UUxAdiMR+HmwjP/MTlfGrJVjRR0uXmf9FV65wjYeceWWmjemgUJ1Ii
         KsRCTRn2zD0xQQcbupmEHq6Nt4LYCxfu67PUSl1bjnxL1YHlXHpef1P83H4uYYvl/S8/
         2+2g==
X-Forwarded-Encrypted: i=1; AL+hErFjcyx7Vfo0tOLZY9xXwskkxcUg9Xc5j4Pw04UJdCcVwu1GzX5wxlY0/7nmcqnA2BnGmez74ZM1E40QGXDs3Y2W@vger.kernel.org
X-Gm-Message-State: AB4q+uEZ5kZr8AOhdfbDySV8jN8yEpExXN7qQdyIKdl7T48ksgEhf0nv
	Ed6MpxLBeTlbVFk27fveNa5v7gm0ITfTGRJUvpW7rJL8t8RWj4BT/t785ffOEDboFy/vr+nkXz4
	SlEhXwmJZW0OLrF7zx9P9GPkRiqCa2pmv+2HTULv7wGey4xwUEIGzRQFkOb/p3le4yVqxgO9l
X-Gm-Gg: AZFdTZdTUKhqqDgtGgKHwZoM+n2Tnxh4UT+swUn244IpIc3bkvU8FheJbsaeA6K/pJj
	JPOF3sv0YxPO33IXysQHCb2c778xK79vORxFzqRd+GLR3JAsVSSoIAZRIi/bHIM6Zco6AuWNSVL
	HEhMQqRGDGQFI9USe0tEkfGGcAGanJnfEcqvtukqCLieQAhtNx2ByIWmliFzSAPrhtoDuQc28hp
	reFv9OtuOBPJuUVGVErYvQP2uf2tq7T5KVS2KVDlfxyUVkQRqFM1uIEZdf0zJfDlm3GyUEROzJv
	2TM7xfxkNOPf7q7/imh9uCK7LALUxVhUIiKh6m7/YlV24G9jCuXpmX31urQYkE8nFzogJagYEc7
	IL4f/bBGXs3Zjj9ISQCzLQnIQLXNb+4qJvqOsMU3RCjdlklMQGgkvnZ5JdJ2WsF9bug6UsQ==
X-Received: by 2002:a05:6214:21a5:b0:921:2dd3:19c5 with SMTP id 6a1803df08f44-923ca204148mr9635386d6.2.1796805590859;
        Wed, 09 Dec 2026 00:39:50 -0800 (PST)
X-Received: by 2002:a05:6214:21a5:b0:921:2dd3:19c5 with SMTP id 6a1803df08f44-923ca204148mr9635206d6.2.1796805590419;
        Wed, 09 Dec 2026 00:39:50 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be6caf4125sm516222a12.20.2026.12.09.00.39.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 00:39:49 -0800 (PST)
Message-ID: <ceff968d-1c0e-4b4e-a4be-7082c579002b@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 09:39:47 +0100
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
Subject: Re: [PATCH] remoteproc: qcom_q6v5_mss: Don't disable a regulator that
 failed to enable
To: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>,
        andersson@kernel.org, mathieu.poirier@linaro.org,
        dmitry.baryshkov@oss.qualcomm.com
Cc: quic_akdwived@quicinc.com, sibi.sankar@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org
References: <20261207165524.1918590-1-gopikrishna.garmidi@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207165524.1918590-1-gopikrishna.garmidi@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzMCBTYWx0ZWRfX9WakU01aWB/D
 yvJFf6xPlkLy7Y77jddwiz7JlfcpjiOnsBIef7msv3TUY124bAJIuvMkMO+v7MK6ASJ4SCA9G+z
 PnjjG5oONoi+FfWPKZtisNT91LcVEw9rO5H4Yup2lr5P6KTUl6jnkRawBdHSLTqnm6N6X1DpU3o
 pUEJOrBPIxUABv/Q0msjb3O+PtBQLrYf4FBknuM/sKQlgccWHRWY48SYDE4QcoHIZPt+eCoesXV
 pkyolYRFKnOyFcswEy1d9ELBBHOQtsrS/bQUCTz/iNdedSLBCSZOAC5WQP1y/5xxe8hymffoLin
 lbjYm9J4ZVV5FqthWugYRCU0avj33C0HmIxH7GTTX0BtM/99rsCS2PVI1mHg1x0HPDh/Oat3kvb
 FrhzTik1kXp5+gXm+oMY0zUOnKA9U2Sfn1bBdYwmQ6AQy8le+2GDQ4HIeQZiFGFU1VsA9YoO314
 ecYPPGr3L4g0H5+FC3g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzMCBTYWx0ZWRfX4mrpcNX1ONvd
 HDREV+3ysxV5oJKylKyKgFDHFiUDVzrLP9DQm7yd6vGylHTKY7jAYmz7+9MIRiN8jE+QdWDM6Yn
 CQPFnTxjJhFfSFMkHcblDWa5fJ6lK84=
X-Proofpoint-GUID: w-L41VfTGKkbMTOIZiFpKXEODfyaX5fa
X-Proofpoint-ORIG-GUID: w-L41VfTGKkbMTOIZiFpKXEODfyaX5fa
X-Authority-Analysis: v=2.4 cv=Wv++otfv c=1 sm=1 tr=0 ts=6b1913d7 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=FH-C201RDjXGVWYtS4wA:9 a=QEXdDO2ut3YA:10
 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 spamscore=0 clxscore=1015 impostorscore=0
 adultscore=0 malwarescore=0 lowpriorityscore=0 priorityscore=1501
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090030

On 12/7/26 5:55 PM, Gopikrishna Garmidi wrote:
> When q6v5_regulator_enable() fails at index i, the error path starts its
> unwind at i and calls regulator_disable() on regs[i], which was never
> enabled (the failure happened in set_voltage, set_load or enable
> itself). This triggers an unbalanced disable warning and can drop a
> reference that another consumer of the supply holds.
> 
> Start the unwind at the previous entry so only regulators that were
> actually enabled are disabled.
> 
> Fixes: 19f902b53b47 ("remoteproc: qcom: Initialize and enable proxy and active regulators.")
> Signed-off-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
> ---
>  drivers/remoteproc/qcom_q6v5_mss.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/remoteproc/qcom_q6v5_mss.c b/drivers/remoteproc/qcom_q6v5_mss.c
> index f6cd6cb688c6..0bb9c26c0460 100644
> --- a/drivers/remoteproc/qcom_q6v5_mss.c
> +++ b/drivers/remoteproc/qcom_q6v5_mss.c
> @@ -336,7 +336,8 @@ static int q6v5_regulator_enable(struct q6v5 *qproc,
>  
>  	return 0;
>  err:
> -	for (; i >= 0; i--) {
> +	/* regs[i] was not enabled, only unwind the ones before it */

This is pretty standard practice, so the comment is a little excessive

A nice follow-up would be to convert all this to regulator_bulk

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
